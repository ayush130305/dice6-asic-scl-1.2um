# eChipHub Design Tapeout Submission Form: values for OS0188 / dice6

Prepared 25-11-2026 for version v1. Upload the files in `submission/`; nothing has been submitted.

## Files to upload

| Item | Value |
|---|---|
| GDSII file | `submission/OS0188_dice6_25112026_v1.gds` |
| Size (`stat -c %s`) | 507976 bytes |
| MD5 (`md5sum`) | `f92991610b87f8830b6d7d0e169d4bd0` |
| MD5 report | `submission/OS0188_dice6_25112026_v1_md5.txt` (`md5sum -c` → OK) |
| DRC report | `submission/OS0188_dice6_25112026_v1_drc.txt` (72 rules, 0 violations, run 25-11-2026 12:22) |
| Top cell | `OS0188` |
| Design name | `dice6` |

## Die and Silicon No. block

| Item | Value |
|---|---|
| Die size | 3000 µm × 3000 µm (3 mm × 3 mm) |
| Xmin / Ymin | 0.000 / 0.000 µm |
| Xmax / Ymax | 3000.000 / 3000.000 µm |
| Silicon No. block | SCL-issued `OS0188` (270 × 60 µm), geometry identical to `gds/OS0188.gds` after the inverse shift (XOR 0.000000 µm² on all 13 layers) |
| Silicon No. block bottom-left X / Y | **314.900 / 349.900 µm** (box to 584.900 / 409.900 µm), inside the pad ring in the lower-left channel. Moved from its issued origin (0,0), where its metal1 would overlap the frame's outer VSS ring (same frame and same position as acc4cpu OS0084). Pure translation of its shapes and 3 char cells, no scaling or editing |
| Layer 999 | 2 polygons (NIELIT limit: 2) |
| Chip art | None |
| Database unit | 0.001 µm |

## Tools

| Item | Value |
|---|---|
| OS | Ubuntu 26.04.1 LTS (`lsb_release -d`) |
| OpenLane | tag 1.0.2, commit `ff5509f65b17bfa4068d5336495ab1718987ff69` (image `ghcr.io/the-openroad-project/openlane:ff5509f6…-amd64`) |
| OpenROAD | `41a51eaf4ca2171c92ff38afb91eb37bbd3f36da` (inside the OpenLane 1.0.2 image) |
| KLayout | 0.30.0 |
| Yosys (synthesis) | 0.52 (git `fee39a3284c9`) |
| Icarus Verilog (simulation) | 12.0 |
| DRC deck | `c1d_drc.drc` (modified 04-09-2026), `…/sclc1d/libs.tech/klayout/tech/drc/c1d_drc.drc` |
| LVS deck | `lvs_os_scl_c1d.lvs` (same `libs.tech/klayout/tech/lvs/` directory) |

Tool versions above were read on this machine on 25-11-2026, except OpenLane and OpenROAD, which are the container
image used by `flow/run_pnr.sh` (same as pwm8-spi and acc4cpu).

Note: place and route ran SCL's template OpenROAD steps (floorplan, PDN, placement, CTS, 2-metal routing) inside the
OpenLane 1.0.2 container through `flow/run_pnr.sh`, not OpenLane's `flow.tcl`. The router used a routing abstract
built from SCL's cell GDS (`flow/gen_route_lef.py`, audited by `flow/audit_route_lef.py`); the GDS cells themselves
are SCL's, unmodified.

## Package type and pin details (paste into the form)

28-pin DIP chip-on-board, 3 mm × 3 mm die, SCL standard 3 mm pad frame (frame3mmx3mm), pads bonded one-to-one to
package pins per SCL's bonding diagram. Output pads: 11 AIPAD00 replaced by SCL io_c1d OPAD04 output-driver pads at
the same pad positions, each driven by an INVR05 in the core; input pads IPAD00; power pads PVDD01/PVSS01 unchanged in
standard positions. Inputs (IPAD00): PAD2 clk (10 MHz), PAD4 rst_n (active-low asynchronous reset), PAD6 roll (button,
active high, 2-flop synchronised). Outputs (OPAD04): PAD1 led[0] top-left, PAD3 led[1] top-right, PAD5 led[2]
middle-left, PAD7 led[3] centre, PAD9 led[4] middle-right, PAD11 led[5] bottom-left, PAD13 led[6] bottom-right,
PAD15 face[0], PAD17 face[1], PAD19 face[2], PAD21 rolling. Unused: IPAD00 PAD8, PAD10, PAD12, PAD14, PAD16, PAD18,
PAD20, PAD22, PAD24 (tie to VSS on the board); AIPAD00 PAD23 (leave open). Power: 2 × PVDD01 (VDD, 5 V) and 2 × PVSS01
(VSS, 0 V) at SCL's fixed positions. 3 inputs, 11 outputs, 9 spare inputs, 1 spare analog pad.

## Timing

| Item | Value |
|---|---|
| Signed-off clock | 100 ns period (**10 MHz**) |
| Constraints | `rst_n` and `roll` false paths (asynchronous), 10 ns output delay budget, 1.0 pF output load |
| Worst setup / hold slack | +78.16 ns (typ) / +0.857 ns (min); TNS 0 at min, typ and max |
| Max safe clock frequency | **10 MHz** (signed off). Not signed off above that: 27-30 internal pins exceed the 2.5 ns library slew limit (worst 4.75 ns at max), so their delays are extrapolated |
| Post-layout SDF simulation | Run at min, typ and max: ALL TESTS PASSED, 30 checks, 0 errors (`sim/postlayout_*.log`) |

## Checklist

| Item | Answer | Evidence |
|---|---|---|
| GDSII provided | **Yes** | `submission/OS0188_dice6_25112026_v1.gds`, 507976 bytes |
| Silicon No. block inserted | **Yes** | at (314.900, 349.900) µm. Extracted block shifted back XOR SCL's `gds/OS0188.gds` = 0.000000 µm² on all 13 layers (`flow/verify_block_move.py`). No other cell touches it except the frame's die-size 28/0 boundary marker |
| 0.005 µm grid | **Yes for all designer geometry** | `checks/grid/offgrid_points_v1.csv`: 0 off-grid vertices in our geometry; die boundary on grid. All 2,260 off-grid vertices are in SCL-supplied cells that must not be edited: Silicon No. block 1,691 (top-cell shapes 998, char cells 693), library and pad cells 566, original pad-frame polygon 3 |
| Top cell = OS0188 | **Yes** | single top cell `OS0188` |
| Origin at (0,0) | **Yes** | die bbox (0,0)–(3000,3000) µm; top-right on an even whole µm |
| DRC clean with latest deck | **Yes, if no newer deck** | 0 violations / 72 rules with `c1d_drc.drc` (04-09-2026). **Check eChipHub for a newer deck before uploading** |
| DRC report included | **Yes** | `submission/OS0188_dice6_25112026_v1_drc.txt` |

Additional verification (not form fields):
- LVS on the final GDS: netlists match (`checks/final_lvs/`).
- Post-layout gate-level simulation with SDF passes at min, typ and max.
- Output pads: each OPAD04 is driven by INVR05 (max_cap 1.488 pF vs OPAD04 input 0.79-1.05 pF), as SCL advised
  (INVR04 or stronger). No pad-driving net appears in the slew, capacitance or fanout reports.
- Design-rule warnings in OpenSTA (not timing failures): 3 cells slightly over max capacitance (worst
  `clkbuf_0_clk` 0.90 pF vs 0.81 pF), 38 over max fanout, and the slew items above. Setup and hold are met at all
  three corners and the SDF simulation passes.

## Board note

The pocket board must tie the nine unused IPAD00 pins to GND (`PCB_DESIGN_REVIEW.md` finding C5).
