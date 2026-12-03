// tb_dice6.v - Self-checking testbench for dice6 (RTL, chip top with pads, gate level, post-layout SDF)
// Run (RTL, short ticks):
//   iverilog -g2005 -Ptb_dice6.PRESC_BITS=4 -o sim/tb_rtl.vvp tb/tb_dice6.v rtl/*.v && vvp -n sim/tb_rtl.vvp
// Run on the chip top with pads (-DCHIP_TOP, needs SCL's c1d.v for OPAD04 / INVR05):
//   iverilog -g2005 -Ttyp -DCHIP_TOP -Ptb_dice6.PRESC_BITS=4 -o sim/tb_chip.vvp tb/tb_dice6.v rtl/*.v rtl/chip/*.v $C1D_V && vvp -n sim/tb_chip.vvp
// Run on the synthesised netlist (the netlist has the real 16-bit prescaler, so PRESC_BITS must be 16; fewer rolls):
//   iverilog -g2005 -Ttyp -DCHIP_TOP -DGATE_LEVEL -Ptb_dice6.PRESC_BITS=16 -Ptb_dice6.ROLLS=12 -o sim/tb_gl.vvp tb/tb_dice6.v rtl/chip/dice6_chip.v syn/dice6_core_netlist.v tb/models/scl_tie_cells.v $C1D_V && vvp -n sim/tb_gl.vvp
// Post-layout: add -gspecify -DSDF_FILE="\"<file.sdf>\"" -Ptb_dice6.EDGE_TOL=25.0 to the gate-level command.
//
// Checks: reset state; LFSR never 0 and period 65,535 (RTL runs only); short bounces ignored; face steps 1..6 while
// held and shows all six; settles on 1-6 after release and stays put; reset during a roll; LED pattern always matches
// the face; with ROLLS >= 300, each face lands within 70-130 % of ROLLS/6.
`timescale 1ns/1ps

module tb_dice6;
    parameter CLK_HALF   = 50;           // clk half period (ns): 10 MHz
    parameter PRESC_BITS = 4;            // Tick = 2^PRESC_BITS clocks (chip: 16)
    parameter ROLLS      = 600;          // Rolls for the distribution test
    // Delay (ns) allowed from an input change to the output it causes (async reset check). 1 for RTL and
    // zero-delay gate level; post-layout SDF runs pass a larger value.
    parameter real EDGE_TOL = 1.0;
    localparam integer TICK = 1 << PRESC_BITS;            // Clocks per tick
    localparam integer NBOUNCE = (PRESC_BITS > 8) ? 3 : 8;   // Fewer bounce trials when ticks are long

    reg        clk;                      // Clock
    reg        rst_n;                    // Reset
    reg        roll;                     // Button
    wire [6:0] led;                      // Pip LEDs
    wire [2:0] face;                     // Face value
    wire       rolling;                  // Rolling flag

    integer errors;                      // Failed checks
    integer checks;                      // Total checks
    integer led_err;                     // LED / face mismatches seen by the monitor
    integer flick_err;                   // Wrong flicker steps
    integer bounce_hits;                 // Clocks with rolling high during the bounce test
    integer i, k, w, hold, extra, lo, hi;   // Helpers
    integer cnt [1:6];                   // Rolls per face
    reg [2:0] last_face;                 // Previous face (flicker monitor)
    reg [2:0] got;                       // Settled face
    reg [6:0] seen;                      // Faces seen while flickering (bit = face)
    reg       track;                     // Flicker monitor enable
    reg       bounce_mon;                // Bounce monitor enable
    reg       ok;                        // Wait result

    // ---- Progress bar on stderr (shows even when stdout is piped through grep) ----------------------
    // Percent = clocks simulated / estimated total clocks for this run (capped at 99 % until the end).
    localparam integer STDERR = 32'h8000_0002;   // Icarus file descriptor for stderr
`ifdef GATE_LEVEL
    localparam integer LFSR_CLKS = 0;           // LFSR period test does not run at gate level
`else
    localparam integer LFSR_CLKS = 65536;
`endif
    localparam integer EST_CLKS = TICK * (3 + 3 * NBOUNCE + 16 + 6 + 6) + 64 + ROLLS * (7 * TICK + 64) + LFSR_CLKS;
    reg [8*24-1:0] stage;                // Name of the current test step
    integer clk_count, pct, last_pct;    // Clocks so far, percent done, last percent drawn

    function [8*20-1:0] bar;             // 20-character bar: '#' per 5 %
        input integer p;
        integer j;
        begin
            for (j = 0; j < 20; j = j + 1) bar[8*(19-j) +: 8] = (j < p / 5) ? "#" : ".";
        end
    endfunction

    initial begin clk_count = 0; last_pct = -1; stage = "start"; end
    always @(posedge clk) begin
        clk_count = clk_count + 1;
        pct = clk_count / (EST_CLKS / 100 + 1);
        if (pct > 99) pct = 99;
        if (pct != last_pct) begin
            last_pct = pct;
            $fwrite(STDERR, "\015[%0s] %2d%%  %0s        ", bar(pct), pct, stage);
        end
    end

`ifdef CHIP_TOP
    // This contains the instantiation for dice6_chip
    dice6_chip dut (
        .clk(clk), .rst_n(rst_n), .roll(roll),
        .led(led), .face(face), .rolling(rolling)
    );
`ifndef GATE_LEVEL
    defparam dut.u_core.u_dice.PRESC_BITS = PRESC_BITS;   // RTL inside the chip top: short ticks
`endif
`else
    // This contains the instantiation for dice6_top
    dice6_top #(.PRESC_BITS(PRESC_BITS)) dut (
        .clk(clk), .rst_n(rst_n), .roll(roll),
        .led(led), .face(face), .rolling(rolling)
    );
`endif

`ifdef SDF_FILE
    initial $sdf_annotate(`SDF_FILE, dut.u_core);
`endif

`ifndef GATE_LEVEL
    // Reference LFSR for the period test (RTL source is compiled in RTL and chip-top runs)
    reg         ref_rst_n;               // Its own reset
    wire [15:0] ref_q;                   // Its state
    integer     period, zeros;           // Period counter, zero states seen
    // This contains the instantiation for lfsr16
    lfsr16 u_ref (.clk(clk), .rst_n(ref_rst_n), .q(ref_q));
`endif

    initial clk = 1'b0;
    always #(CLK_HALF) clk = ~clk;

    // Expected pip pattern for a face
    function [6:0] pattern;
        input [2:0] f;
        begin
            case (f)
                3'd1:    pattern = 7'h08;
                3'd2:    pattern = 7'h41;
                3'd3:    pattern = 7'h49;
                3'd4:    pattern = 7'h63;
                3'd5:    pattern = 7'h6B;
                3'd6:    pattern = 7'h77;
                default: pattern = 7'h00;
            endcase
        end
    endfunction

    task check;
        input [8*56-1:0] name;
        input integer    gotv;
        input integer    expv;
        begin
            checks = checks + 1;
            if (gotv !== expv) begin
                errors = errors + 1;
                $display("FAIL %0s: got %0d expected %0d", name, gotv, expv);
            end
        end
    endtask

    // Wait up to max clocks (sampling at negedge) for rolling to equal val
    task wait_rolling;
        input        val;
        input integer max;
        output       done;
        integer n;
        begin
            done = 1'b0; n = 0;
            while (n < max && !done) begin
                @(negedge clk);
                if (rolling === val) done = 1'b1;
                n = n + 1;
            end
        end
    endtask

    // Press, hold for hold_ticks ticks + extra_clks clocks, release, let it settle
    task do_roll;
        input integer hold_ticks;
        input integer extra_clks;
        output [2:0]  result;
        begin
            @(negedge clk) roll = 1'b1;
            wait_rolling(1'b1, 3 * TICK + 8, ok);
            check("rolling rises after a press", ok, 1);
            repeat (hold_ticks * TICK + extra_clks) @(negedge clk);
            roll = 1'b0;
            wait_rolling(1'b0, 3 * TICK + 8, ok);
            check("rolling falls after the release", ok, 1);
            repeat (64) @(negedge clk);              // Settle: each try fails with p = 1/4, 64 tries is plenty
            result = face;
        end
    endtask

    // LED pattern must always match the face (sampled mid-cycle, outputs have settled)
    always @(negedge clk) if (rst_n === 1'b1) begin
        if (led !== pattern(face)) begin
            if (led_err < 5) $display("FAIL led = %h for face %0d at %0t ns", led, face, $realtime);
            led_err = led_err + 1;
        end
    end

    // While rolling, every face change must be one step up (6 wraps to 1)
    always @(negedge clk) if (track) begin
        if (face !== last_face) begin
            if (face !== ((last_face == 3'd0 || last_face >= 3'd6) ? 3'd1 : last_face + 3'd1)) begin
                if (flick_err < 5) $display("FAIL flicker %0d -> %0d at %0t ns", last_face, face, $realtime);
                flick_err = flick_err + 1;
            end
            seen[face] = 1'b1;
            last_face  = face;
        end
    end

    // During the bounce test rolling must stay low
    always @(negedge clk) if (bounce_mon && rolling !== 1'b0) bounce_hits = bounce_hits + 1;

    initial begin
        errors = 0; checks = 0; led_err = 0; flick_err = 0; bounce_hits = 0;
        track = 1'b0; bounce_mon = 1'b0; seen = 7'd0; last_face = 3'd0; got = 3'd0;
        for (k = 1; k <= 6; k = k + 1) cnt[k] = 0;
        rst_n = 1'b0; roll = 1'b0;
`ifndef GATE_LEVEL
        ref_rst_n = 1'b0;
`endif
        $display("tb_dice6: PRESC_BITS=%0d (tick = %0d clocks), ROLLS=%0d, EDGE_TOL=%0.1f ns", PRESC_BITS, TICK, ROLLS, EDGE_TOL);

        // 1. Reset state
        stage = "reset";
        repeat (3) @(negedge clk);
        check("face is 0 in reset", face, 0);
        check("LEDs off in reset", led, 0);
        check("rolling low in reset", rolling, 0);
        @(negedge clk) rst_n = 1'b1;
        repeat (3 * TICK) @(negedge clk);
        check("face still 0 with no press", face, 0);
        check("rolling still low with no press", rolling, 0);

`ifndef GATE_LEVEL
        // 2. LFSR: never 0, back to the seed after exactly 65,535 shifts
        stage = "LFSR period";
        @(negedge clk) ref_rst_n = 1'b1;
        period = 0; zeros = 0;
        begin : lfsr_loop
            repeat (70000) begin
                @(negedge clk);
                period = period + 1;
                if (ref_q == 16'd0) zeros = zeros + 1;
                if (ref_q == 16'hACE1) disable lfsr_loop;
            end
        end
        check("LFSR never reaches 0", zeros, 0);
        check("LFSR period", period, 65535);
`endif

        // 3. Bounces shorter than one tick, at random phases, must be ignored
        stage = "bounce";
        bounce_mon = 1'b1;
        for (i = 0; i < NBOUNCE; i = i + 1) begin
            repeat ({$random} % TICK) @(negedge clk);
            w = 1 + {$random} % (TICK - 3);
            roll = 1'b1;
            repeat (w) @(negedge clk);
            roll = 1'b0;
            repeat (2 * TICK + 4) @(negedge clk);
        end
        bounce_mon = 1'b0;
        check("short bounces ignored (rolling stayed low)", bounce_hits, 0);
        check("face unchanged by bounces", face, 0);

        // 4. Hold: face steps 1 -> 6 -> 1, all six faces appear
        stage = "flicker";
        @(negedge clk) roll = 1'b1;
        wait_rolling(1'b1, 3 * TICK + 8, ok);
        check("rolling rises after a press", ok, 1);
        last_face = face; seen = 7'd0; track = 1'b1;
        repeat (14 * TICK) @(negedge clk);
        track = 1'b0;
        check("face steps by one while rolling", flick_err, 0);
        check("all six faces shown while rolling", seen[6:1], 63);

        // 5. Release: settles on 1-6 and stays put
        stage = "release";
        roll = 1'b0;
        wait_rolling(1'b0, 3 * TICK + 8, ok);
        check("rolling falls after the release", ok, 1);
        repeat (64) @(negedge clk);
        got = face;
        check("settled face is 1-6", (got >= 3'd1 && got <= 3'd6), 1);
        repeat (4 * TICK) @(negedge clk);
        check("face stays put after settling", face, got);

        // 6. Reset in the middle of a roll clears everything at once (asynchronous)
        stage = "reset mid-roll";
        @(negedge clk) roll = 1'b1;
        wait_rolling(1'b1, 3 * TICK + 8, ok);
        repeat (TICK) @(negedge clk);
        #(CLK_HALF / 2) rst_n = 1'b0;                 // Away from a clk edge
        #(EDGE_TOL + 1.0);
        check("reset during a roll: face 0", face, 0);
        check("reset during a roll: LEDs off", led, 0);
        check("reset during a roll: rolling low", rolling, 0);
        @(negedge clk) roll = 1'b0;
        repeat (4) @(negedge clk);
        rst_n = 1'b1;
        repeat (3 * TICK) @(negedge clk);
        check("face 0 after reset with no press", face, 0);

        // 7. Many rolls with random hold times: always 1-6, all faces about equally likely
        for (i = 0; i < ROLLS; i = i + 1) begin
            hold  = 2 + {$random} % 4;
            extra = {$random} % TICK;
            $sformat(stage, "roll %0d/%0d", i + 1, ROLLS);
            do_roll(hold, extra, got);
            check("rolled face is 1-6", (got >= 3'd1 && got <= 3'd6), 1);
            if (got >= 3'd1 && got <= 3'd6) cnt[got] = cnt[got] + 1;
        end
        $display("faces over %0d rolls: 1:%0d 2:%0d 3:%0d 4:%0d 5:%0d 6:%0d",
                 ROLLS, cnt[1], cnt[2], cnt[3], cnt[4], cnt[5], cnt[6]);
        if (ROLLS >= 300) begin
            lo = ROLLS * 7 / 60; hi = ROLLS * 13 / 60;   // 70 % and 130 % of ROLLS/6
            for (k = 1; k <= 6; k = k + 1) begin
                checks = checks + 1;
                if (cnt[k] < lo || cnt[k] > hi) begin
                    errors = errors + 1;
                    $display("FAIL face %0d came up %0d times, expected %0d-%0d", k, cnt[k], lo, hi);
                end
            end
        end

        check("LED pattern always matched the face", led_err, 0);
        $fwrite(STDERR, "\015[%0s] 100%%  done                    \n", bar(100));
        $display("%s: %0d checks, %0d errors", errors ? "TESTS FAILED" : "ALL TESTS PASSED", checks, errors);
        $finish;
    end
endmodule
