// dice6_core.v - Place-and-route block for dice6: the design plus output drivers for OPAD04 pads.
// OPAD04 output pads invert (PAD = ~IN1), so every output leaves the core inverted (_pn) through an
// INVR05 driver, and the pad restores the true level. This is the module placed and routed inside the
// 3 mm pad frame. Simulate with SCL's c1d.v (INVR05 model).
`timescale 1ns/1ps

module dice6_core (
    input  wire       clk,               // 10 MHz clock (from IPAD00, PAD2)
    input  wire       rst_n,             // Asynchronous active-low reset (from IPAD00, PAD4)
    input  wire       roll,              // Roll button (from IPAD00, PAD6)
    output wire [6:0] led_pn,            // Inverted pip LEDs, to OPAD04 IN1 (PAD1..PAD13, odd)
    output wire [2:0] face_pn,           // Inverted face value, to OPAD04 IN1 (PAD15, PAD17, PAD19)
    output wire       rolling_pn         // Inverted rolling flag, to OPAD04 IN1 (PAD21)
);
    wire [6:0] led;                      // True-polarity LEDs from the design
    wire [2:0] face;                     // True-polarity face from the design
    wire       rolling;                  // True-polarity rolling flag
    genvar     g;                        // Driver loop index

    // This contains the instantiation for dice6_top
    dice6_top u_dice (
        .clk(clk), .rst_n(rst_n), .roll(roll),
        .led(led), .face(face), .rolling(rolling)
    );

    // One INVR05 per LED
    generate for (g = 0; g < 7; g = g + 1) begin : drv_led
        // This contains the instantiation for INVR05
        INVR05 u_drv (.IN1(led[g]), .OUT1(led_pn[g]));
    end endgenerate

    // One INVR05 per face bit
    generate for (g = 0; g < 3; g = g + 1) begin : drv_face
        // This contains the instantiation for INVR05
        INVR05 u_drv (.IN1(face[g]), .OUT1(face_pn[g]));
    end endgenerate

    // This contains the instantiation for INVR05
    INVR05 u_drv_rolling (.IN1(rolling), .OUT1(rolling_pn));
endmodule
