// lfsr16.v - 16-bit Fibonacci LFSR, polynomial x^16 + x^14 + x^13 + x^11 + 1 (taps 16, 14, 13, 11).
// Shifts left once per clk. Maximal length: it visits all 65,535 non-zero states, then repeats; it can never
// reach 0 because reset loads the non-zero SEED.
`timescale 1ns/1ps

module lfsr16 #(
    parameter [15:0] SEED = 16'hACE1     // Reset value (must not be 0)
) (
    input  wire        clk,              // Clock
    input  wire        rst_n,            // Asynchronous active-low reset
    output reg  [15:0] q                 // LFSR state
);
    wire fb;                             // Feedback bit: XOR of the tap bits

    // Taps 16, 14, 13, 11 are bits 15, 13, 12, 10
    assign fb = q[15] ^ q[13] ^ q[12] ^ q[10];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) q <= SEED;
        else        q <= {q[14:0], fb};
    end
endmodule
