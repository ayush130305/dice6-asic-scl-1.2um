// btn_sync.v - Push-button input: 2-flop synchroniser, then a debounce that samples once per tick.
// btn_q changes only when two tick samples in a row agree, so any pulse shorter than one tick period
// (contact bounce, glitches) is ignored. Press / release latency: 1-2 tick periods.
`timescale 1ns/1ps

module btn_sync (
    input  wire clk,                     // Clock
    input  wire rst_n,                   // Asynchronous active-low reset
    input  wire tick,                    // One-clk pulse, once per sample period
    input  wire btn_in,                  // Raw button (asynchronous to clk)
    output reg  btn_q                    // Debounced, synchronous button level
);
    reg s1, s2;                          // Synchroniser flops
    reg samp;                            // Previous tick sample

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s1    <= 1'b0;
            s2    <= 1'b0;
            samp  <= 1'b0;
            btn_q <= 1'b0;
        end else begin
            s1 <= btn_in;
            s2 <= s1;
            if (tick) begin
                samp <= s2;
                if (s2 == samp) btn_q <= s2;   // Two equal samples in a row -> accept
            end
        end
    end
endmodule
