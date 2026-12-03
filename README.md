# dice6: One-Button Electronic Dice ASIC

A small digital chip, taken from RTL to a signed-off GDSII on the **SCL 1.2 µm (C1D) open-source PDK**. You hold the
roll button and the face cycles through 1 to 6. When you let go, it settles on a random face from a 16-bit LFSR. Seven
LED outputs show the face as dice pips.

<p align="center">
  <img src="images/1_chip/chip_full.png" alt="dice6 full-chip layout: 3 mm x 3 mm die, pad ring and routed core" width="520">
</p>

| | |
|---|---|
| Process | SCL 1.2 µm CMOS (C1D), 2 metal layers, 5 V |
| Die | 3 mm × 3 mm, SCL standard pad frame, 28-pin DIP chip-on-board |
| Core | 146 standard cells, 41 flip-flops |
| Clock | 10 MHz, signed off at min / typ / max |
| Silicon No. | OS0188 |
| Status | Submission package v1 built 25-11-2026: DRC clean (0 violations / 72 rules), LVS match |

## How it works

```
roll ─► 2-flop sync ─► sample per tick (debounce) ─► roll / settle FSM ─► face[2:0] ─► pip decoder ─► led[6:0]
                                ▲                              ▲
                  16-bit prescaler (6.55 ms tick)      16-bit LFSR (x^16+x^14+x^13+x^11+1)
```

- **Debounce:** `roll` goes through a 2-flop synchroniser. It is then sampled once per prescaler tick (65,536 clocks,
  6.55 ms at 10 MHz), which is longer than contact bounce lasts.
- **Rolling:** while the button is held, the face steps 1 → 6 → 1 once per tick and `rolling` is high.
- **Settle:** after release, each clock reads three LFSR bits `{lfsr[15], lfsr[10], lfsr[5]}`. A value of 0-5 sets
  the face to value + 1. A value of 6 or 7 is rejected and the next clock tries again (rejection sampling), so all
  six faces are equally likely.
- **Reset:** `rst_n` is asynchronous and active low. The LFSR loads seed `16'hACE1` and the face is 0 (all LEDs off).

### LED pattern

LEDs are placed like the pips on a real die: TL TR on top, ML C MR in the middle, BL BR at the bottom (`led[0]` = TL).

| Face | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| `led[6:0]` | `00` | `08` | `41` | `49` | `63` | `6B` | `77` |

## Pinout (28-pin DIP)

| Signal | Dir | Pad | Notes |
|---|---|---|---|
| `clk` | in | PAD2 | 10 MHz |
| `rst_n` | in | PAD4 | active low, asynchronous |
| `roll` | in | PAD6 | active high, push button with pull-down |
| `led[0..6]` | out | PAD1, 3, 5, 7, 9, 11, 13 | TL, TR, ML, C, MR, BL, BR |
| `face[0..2]` | out | PAD15, 17, 19 | binary face value |
| `rolling` | out | PAD21 | high while the button is held |
| VDD / VSS | power | SCL fixed positions | 2 × PVDD01, 2 × PVSS01 |
| unused | | PAD8-PAD24 (even), PAD23 | tie unused inputs to VSS on the board |

Inputs use IPAD00 pads. Outputs use OPAD04 driver pads, which invert, so each one is driven by an INVR05 in the core.

## Verification and sign-off

| Check | Result | Evidence |
|---|---|---|
| RTL simulation | 30 self-checks pass (reset, LFSR period 65,535, flicker, debounce, LED map, face distribution) | `tb/tb_dice6.v` |
| Gate-level simulation | passes through the real pad and cell models | `sim/` |
| Post-layout SDF simulation | ALL TESTS PASSED at min, typ and max | `sim/postlayout_*.log` |
| Static timing (10 MHz) | worst setup slack +78.16 ns (typ), hold +0.857 ns (min), TNS 0 at all corners | `signoff/` |
| DRC (SCL `c1d_drc.drc`) | 0 violations, 72 rules | `submission/*_drc.txt` |
| LVS (core, chip, final GDS) | netlists match | `checks/*_lvs/`, `submission/*_lvs.log` |
| Grid (0.005 µm) | 0 off-grid vertices in designer geometry | `checks/grid/` |

The full form values and evidence for the tapeout submission are in [FORM_VALUES.md](FORM_VALUES.md).

## Flow

| Step | Tool |
|---|---|
| RTL simulation | Icarus Verilog 12.0, Verilator lint |
| Synthesis | Yosys 0.52 |
| Floorplan, placement, CTS, routing | OpenROAD (inside the OpenLane 1.0.2 container), driven by `flow/run_pnr.sh` |
| DRC, LVS, GDS assembly | KLayout 0.30.0 with SCL's C1D decks |
| Parasitic extraction and STA | OpenROAD / OpenSTA (`flow/rcx_sta.tcl`) |

Place and route runs SCL's template OpenROAD steps rather than OpenLane's `flow.tcl`. The router uses a routing
abstract built from SCL's cell GDS (`flow/gen_route_lef.py`) and checked by `flow/audit_route_lef.py`, so routing
matches the real cell geometry. A small library-qualification block (`flow/libtest/`) is checked for DRC and LVS
before the chip is routed.

[docs/dice6_workflow.md](docs/dice6_workflow.md) has every step with its command and the result you should see.

### Reproducing

You need the SCL C1D open-source PDK, OpenLane 1.0.2 (Docker), Yosys, Icarus Verilog and KLayout. Edit the paths in
`flow/env.sh` to match your install. Keep the project path free of spaces.

```bash
. flow/env.sh
iverilog -g2005 -Ptb_dice6.PRESC_BITS=4 -o sim/tb_rtl.vvp tb/tb_dice6.v rtl/*.v && vvp -n sim/tb_rtl.vvp
yosys -q -l syn/synth.log syn/synth_dice6_core.ys
flow/make_frame.sh flow/padmap_dice6_3mm.json
flow/run_pnr.sh flow/padmap_dice6_3mm.json
flow/after_route.sh core
flow/run_signoff.sh flow/padmap_dice6_3mm.json
```

## Repository layout

| Path | Contents |
|---|---|
| `rtl/` | `dice6_top.v`, `lfsr16.v`, `btn_sync.v`; `rtl/chip/` has the core wrapper and the pad-level chip top |
| `tb/` | self-checking testbench and tie-cell models |
| `syn/` | Yosys script, SDC constraints, filtered liberty, gate netlist |
| `flow/` | P&R, DRC/LVS, sign-off, GDS assembly and image scripts; pad map `padmap_dice6_3mm.json` |
| `pnr/` | routing LEFs, routed core database, library test block |
| `lvs/` | CDL / SPICE netlists for LVS |
| `checks/` | DRC and LVS results for the frame, core, chip and final GDS |
| `signoff/` | STA reports at min / typ / max |
| `sim/` | gate-level and post-layout simulation logs |
| `gds/`, `layout/` | Silicon No. block, pad frame |
| `submission/` | final GDS, DRC / LVS reports, MD5 |
| `images/` | layout renders and the test PCB |
| `docs/` | step-by-step workflow |

## Test board

The chip goes on a small battery-powered pocket PCB (`dice6_pocket`) with seven pip LEDs, a roll button, an on-board
clock, a 1S LiPo with charger, and a 5 V boost converter.

<p align="center">
  <img src="images/dice6_pcb_render.png" alt="dice6 pocket PCB render" width="420">
</p>

## Acknowledgements

Fabrication on SCL Mohali's 1.2 µm process through the eChipHub / NIELIT programme. The standard cells, pad frame and
DRC/LVS decks come from SCL's open-source C1D PDK.
