// dice6_chip.v - Chip-level top for dice6 in the SCL C1D 3 mm x 3 mm pad frame (28-pin DIP)
// Inputs : IPAD00 on even pads (series resistor + ESD, passive) -> wired straight to the core.
//          IPAD00 has no Verilog model, so the input pads are not instantiated here.
// Outputs: 11 of the frame's AIPAD00 pads replaced by OPAD04 (inverting output driver, PAD = ~IN1),
//          fed by INVR05 drivers in the core. All other pads stay as SCL placed them.
// Power  : PVDD01 / PVSS01 at SCL's fixed frame positions (not modelled).
// Port names match dice6_top, so tb/tb_dice6.v drives either (compile with -DCHIP_TOP).
// Simulate with SCL's c1d.v (provides OPAD04 and INVR05).
//
// Pad map (docs/dice6_workflow.md, "Pins"):
//   PAD1  led[0] TL   PAD2  clk     PAD15 face[0]
//   PAD3  led[1] TR   PAD4  rst_n   PAD17 face[1]
//   PAD5  led[2] ML   PAD6  roll    PAD19 face[2]
//   PAD7  led[3] C                  PAD21 rolling
//   PAD9  led[4] MR
//   PAD11 led[5] BL
//   PAD13 led[6] BR
//   All other signal pads are unused (inputs: tie to VSS on the board; AIPAD00: leave open).
`timescale 1ns/1ps

module dice6_chip (
    input  wire       clk,               // PAD2  - 10 MHz clock
    input  wire       rst_n,             // PAD4  - asynchronous active-low reset
    input  wire       roll,              // PAD6  - roll button, active high
    output wire [6:0] led,               // PAD1..PAD13 (odd) - pip LEDs
    output wire [2:0] face,              // PAD15, PAD17, PAD19 - face value
    output wire       rolling            // PAD21 - high while the button is held
);
    wire [6:0] led_pn;                   // Inverted LEDs from the core
    wire [2:0] face_pn;                  // Inverted face from the core
    wire       rolling_pn;               // Inverted rolling flag from the core

    // This contains the instantiation for dice6_core
    dice6_core u_core (
        .clk(clk), .rst_n(rst_n), .roll(roll),
        .led_pn(led_pn), .face_pn(face_pn), .rolling_pn(rolling_pn)
    );

    // This contains the instantiation for OPAD04
    OPAD04 pad01_led0  (.PAD(led[0]),  .IN1(led_pn[0]));

    // This contains the instantiation for OPAD04
    OPAD04 pad03_led1  (.PAD(led[1]),  .IN1(led_pn[1]));

    // This contains the instantiation for OPAD04
    OPAD04 pad05_led2  (.PAD(led[2]),  .IN1(led_pn[2]));

    // This contains the instantiation for OPAD04
    OPAD04 pad07_led3  (.PAD(led[3]),  .IN1(led_pn[3]));

    // This contains the instantiation for OPAD04
    OPAD04 pad09_led4  (.PAD(led[4]),  .IN1(led_pn[4]));

    // This contains the instantiation for OPAD04
    OPAD04 pad11_led5  (.PAD(led[5]),  .IN1(led_pn[5]));

    // This contains the instantiation for OPAD04
    OPAD04 pad13_led6  (.PAD(led[6]),  .IN1(led_pn[6]));

    // This contains the instantiation for OPAD04
    OPAD04 pad15_face0 (.PAD(face[0]), .IN1(face_pn[0]));

    // This contains the instantiation for OPAD04
    OPAD04 pad17_face1 (.PAD(face[1]), .IN1(face_pn[1]));

    // This contains the instantiation for OPAD04
    OPAD04 pad19_face2 (.PAD(face[2]), .IN1(face_pn[2]));

    // This contains the instantiation for OPAD04
    OPAD04 pad21_roll  (.PAD(rolling), .IN1(rolling_pn));
endmodule
