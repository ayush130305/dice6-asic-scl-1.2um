// dice6_top.v - One-button electronic dice.
// Hold roll: the face steps 1 -> 6 -> 1 once per tick. Release: the face settles on a random value from the LFSR.
//   tick     : once every 2^PRESC_BITS clocks (16 -> 65,536 clocks = 6.55 ms at 10 MHz); the testbench uses fewer
//   settle   : after release, each clk takes r = {lfsr[15], lfsr[10], lfsr[5]}; r = 0-5 -> face = r + 1, r = 6, 7
//              -> try again next clk (rejection sampling). The three bits are 5 apart, so after one shift a retry
//              reads three different state bits and the six faces stay equally likely.
//   led[6:0] : pips TL, TR, ML, C, MR, BL, BR (bit 0 = TL); all off while face = 0 (after reset).
`timescale 1ns/1ps

module dice6_top #(
    parameter PRESC_BITS = 16            // Tick period = 2^PRESC_BITS clocks
) (
    input  wire       clk,               // 10 MHz clock
    input  wire       rst_n,             // Asynchronous active-low reset
    input  wire       roll,              // Roll button, active high (asynchronous)
    output reg  [6:0] led,               // Pip LEDs, active high
    output reg  [2:0] face,              // Face value 1-6 (0 after reset)
    output wire       rolling            // High while the (debounced) button is held
);
    reg  [PRESC_BITS-1:0] presc;         // Tick prescaler
    wire                  tick;          // One clk every 2^PRESC_BITS clocks
    /* verilator lint_off UNUSEDSIGNAL */
    wire [15:0]           lfsr;          // LFSR state (only 3 bits are sampled)
    /* verilator lint_on UNUSEDSIGNAL */
    wire [2:0]            r;             // Random sample for the settle step
    wire                  btn_q;         // Debounced button
    reg                   btn_prev;      // btn_q one clk ago (release detection)
    reg                   pending;       // Released, face not yet settled

    assign tick    = &presc;
    assign r       = {lfsr[15], lfsr[10], lfsr[5]};
    assign rolling = btn_q;

    // This contains the instantiation for lfsr16
    lfsr16 u_lfsr (.clk(clk), .rst_n(rst_n), .q(lfsr));

    // This contains the instantiation for btn_sync
    btn_sync u_btn (.clk(clk), .rst_n(rst_n), .tick(tick), .btn_in(roll), .btn_q(btn_q));

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            presc    <= {PRESC_BITS{1'b0}};
            face     <= 3'd0;
            btn_prev <= 1'b0;
            pending  <= 1'b0;
        end else begin
            presc    <= presc + {{(PRESC_BITS-1){1'b0}}, 1'b1};
            btn_prev <= btn_q;
            if (btn_q) begin                                   // Rolling: step the face once per tick
                pending <= 1'b0;
                if (tick) face <= (face == 3'd0 || face >= 3'd6) ? 3'd1 : face + 3'd1;
            end else if (btn_prev) begin                       // Just released
                pending <= 1'b1;
            end else if (pending && r < 3'd6) begin            // Settle on the first accepted sample
                face    <= r + 3'd1;
                pending <= 1'b0;
            end
        end
    end

    // Pip pattern for the face
    always @(*) begin
        case (face)
            3'd1:    led = 7'h08;             // C
            3'd2:    led = 7'h41;             // TL BR
            3'd3:    led = 7'h49;             // TL C BR
            3'd4:    led = 7'h63;             // TL TR BL BR
            3'd5:    led = 7'h6B;             // TL TR C BL BR
            3'd6:    led = 7'h77;             // TL TR ML MR BL BR
            default: led = 7'h00;             // 0 (reset) and unused 7: all off
        endcase
    end
endmodule
