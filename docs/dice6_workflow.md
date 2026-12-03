# dice6: Electronic Dice Chip, RTL to GDSII

Nov 14, 2026 · Ayush Jain · online copy: https://claude.ai/artifact/5n17ArKqj1qNccht4gv9cg

## What fits

dice6 is a one-button electronic dice for SCL's 3 mm x 3 mm frame: about 40 flip-flops, 3 inputs and 11 outputs, well inside the limits below (acc4cpu used the same frame). Follow the steps in order; each one ends with the result you must see before moving on.

| Limit | Value | Where it comes from |
| --- | --- | --- |
| Package | 28-pin DIP, 24 signal pads + 4 power pads | 3 mm frame (acc4cpu) |
| Inputs | up to about 12, on IPAD00 (even pads) | acc4cpu used 11 |
| Outputs | up to about 12, on OPAD04 (odd pads; the pad inverts, so the core drives an INVR05 per output) | acc4cpu used 12 |
| Core | 1.6 mm x 1.6 mm = 2.56 mm² | acc4cpu routed core |
| Cell budget | aim for under 1.0 mm² of cells, about 40 % of the core | acc4cpu: 0.66 mm², 310 cells, 26 % |
| Flip-flops | about 50 at most (one DFCL11 = 100.8 um x 48.7 um = 0.0049 mm²) | 19 in acc4cpu |
| Clock | 10 MHz is easy; both chips had over 60 ns of setup slack | sign-off results |

Rule of thumb: count flip-flops first. Each one, with its share of logic and buffers, costs about 0.01-0.02 mm² of core on C1D.

## The chip

Hold the **roll** button and the face flickers through 1-6; let go and it settles on a random face picked from a 16-bit LFSR. Seven LEDs show the face as dice pips.

### Behaviour

1. **Reset** (`rst_n` low): LFSR loads seed `16'hACE1`, face = 0 (all LEDs off), prescaler cleared.
2. **LFSR:** 16-bit Fibonacci LFSR, taps 16, 14, 13, 11 (x^16 + x^14 + x^13 + x^11 + 1), shifts every `clk`. It never reaches 0, period 65,535.
3. **Prescaler:** a `PRESC_BITS`-bit counter (16 on the chip) makes one `tick` every 65,536 clocks = 6.55 ms at 10 MHz. The testbench overrides it to 4 so simulations stay short.
4. **Button:** `roll` goes through a 2-flop synchroniser, then is sampled once per `tick` (`btn_q`). Sampling every 6.55 ms is the debounce: contact bounce is shorter than that.
5. **Rolling:** while `btn_q` = 1, face steps 1 -> 2 -> ... -> 6 -> 1 on each tick, and `rolling` = 1.
6. **Settle:** when `btn_q` falls, a `pending` flag is set. On each following `clk`, if `lfsr[2:0]` is 0-5, face = `lfsr[2:0] + 1` and `pending` clears; values 6 and 7 are skipped (rejection sampling keeps all six faces equally likely).
7. **Outputs:** `face[2:0]` (binary 1-6, 0 after reset), `led[6:0]` (pip pattern, decoded from face), `rolling`.

### Pins (3 mm frame, 28-pin DIP)

Inputs use IPAD00 on even pads, outputs OPAD04 on odd pads, the same pattern as acc4cpu. OPAD04 inverts, so the core drives each output inverted (`_pn`) through an INVR05 and the pad restores the true level.

| Signal | Dir | Pad | Notes |
| --- | --- | --- | --- |
| `clk` | in | PAD2 | 10 MHz |
| `rst_n` | in | PAD4 | active low, asynchronous |
| `roll` | in | PAD6 | active high, from a push button with a pull-down |
| `led[0]`-`led[6]` | out | PAD1, 3, 5, 7, 9, 11, 13 | TL, TR, ML, C, MR, BL, BR |
| `face[0]`-`face[2]` | out | PAD15, 17, 19 | binary face value |
| `rolling` | out | PAD21 | high while the button is held |
| unused | | PAD8-PAD24 even, PAD23 | tie unused inputs to VSS on the board |

### LED pattern

LEDs sit like a real dice face: TL TR on top, ML C MR in the middle, BL BR at the bottom.

| Face | LEDs on | `led[6:0]` |
| --- | --- | --- |
| 0 (after reset) | none | `7'h00` |
| 1 | C | `7'h08` |
| 2 | TL, BR | `7'h41` |
| 3 | TL, C, BR | `7'h49` |
| 4 | TL, TR, BL, BR | `7'h63` |
| 5 | TL, TR, C, BL, BR | `7'h6B` |
| 6 | TL, TR, ML, MR, BL, BR | `7'h77` |

### Size estimate

| Part | Flip-flops |
| --- | --- |
| LFSR | 16 |
| Prescaler | 16 |
| Button sync + sample + previous | 4 |
| Face + pending | 4 |
| **Total** | **about 40** (acc4cpu: 19) |

Expect roughly 200-300 cells and 0.4-0.6 mm² of cell area after buffering, under acc4cpu's 0.66 mm².

## Project setup (once)

The flow is pwm8-spi's (the newer one, with the routing-abstract audit and library test), pointed at the 3 mm frame. Keep the project path free of spaces: Yosys and the OpenROAD container break on `ic design`.

1. Make the folder and a space-free link, and work only through the link:

```bash
mkdir -p ~/Desktop/"ic design"/dice6/{rtl/chip,tb/models,syn,flow,sim,pnr,lvs,checks,layout/art,docs,submission,gds,images} && ln -s ~/Desktop/"ic design"/dice6 ~/dice6 && cd ~/dice6
```

2. Copy the flow and the reusable pieces from pwm8-spi:

```bash
P=~/Desktop/"ic design"/pwm8_spi; cp -r "$P"/flow/* flow/ && rm -rf flow/__pycache__ flow/padmap_pwm8_5mm.json flow/images_pwm8.sh flow/image_slices_pwm8.v && cp "$P"/syn/{filter_lib.py,dont_use.txt,dont_use_abc.txt,map_nnd301.v} syn/ && cp "$P"/tb/models/scl_tie_cells.v tb/models/
```

3. Rename the pwm8 names inside the copied scripts. Find them all first:

```bash
grep -nE "pwm8|5mm|OS0097" flow/*.sh flow/*.tcl flow/*.py flow/libtest/*
```

| File | Change |
| --- | --- |
| `flow/env.sh` | nothing (paths are relative to the project) |
| `flow/run_pnr.sh`, `flow/run_signoff.sh`, `flow/make_frame.sh` | default padmap -> `flow/padmap_dice6_3mm.json`; container name `pwm8flow` -> `dice6flow` |
| `flow/run_signoff.sh` | testbench `tb/tb_dice6.v`, chip top `rtl/chip/dice6_chip.v`, parameter `-Ptb_dice6.EDGE_TOL=25.0`, drop the `SCLK_HALF` / `CLK_HALF` lines that are pwm8-only |
| `flow/after_route.sh` | `MAP=flow/padmap_dice6_3mm.json`, `D=pnr/dice6_core`, every `pwm8_spi_core` -> `dice6_core`; the final step: your Silicon No., design name `dice6`, block and art positions for the 3 mm frame |
| `flow/libtest/run_libtest.sh` | netlist `syn/dice6_core_netlist.v` |
| `flow/pnr_core.tcl`, `flow/rcx_sta.tcl` | comments only, plus any `pwm8` file name grep shows |

4. Start the padmap from acc4cpu's (same frame), then edit it:

```bash
cp ~/Desktop/"ic design"/acc4cpu/flow/padmap_acc4.json flow/padmap_dice6_3mm.json
```

Set `design` = `dice6_core`, add `netlist` = `syn/dice6_core_netlist.v`, `sdc` = `syn/dice6_core.sdc`, `frame` = `3mmx3mm`, `frame_gds` / `frame_cdl` = `layout/frame/frame3mmx3mm_opad.*`, `opad_list` = `PAD1,PAD3,PAD5,PAD7,PAD9,PAD11,PAD13,PAD15,PAD17,PAD19,PAD21`, and `pins` from the pin table (`clk` -> `PAD2_OUT`, `led_pn[0]` -> `PAD1_IN`, and so on). Keep acc4cpu's die (1600 x 1600 at 700, 700) and power stripes (VDD 1308.75, VSS 1698.35).

## Step 0: environment

```bash
cd ~/dice6 && . flow/env.sh && echo "PDK: $C1D" && ls $C1D_V
```

Expected: the PDK path, then the path of `c1d.v`. Run this in every new terminal.

## Step 1: RTL and RTL simulation

Write these files (plain Verilog-2005, `` `timescale 1ns/1ps `` at the top of each):

| File | Contents |
| --- | --- |
| `rtl/lfsr16.v` | the LFSR, seed `16'hACE1` on reset |
| `rtl/btn_sync.v` | 2-flop synchroniser + per-tick sample |
| `rtl/dice6_top.v` | prescaler (`parameter PRESC_BITS = 16`), roll / settle logic, face register, LED decoder |
| `rtl/chip/dice6_core.v` | `dice6_top` + 11 INVR05 output drivers (copy the pattern of `pwm8_spi_core.v`) |
| `rtl/chip/dice6_chip.v` | core + 11 OPAD04 pads, pad map in the header |
| `tb/tb_dice6.v` | self-checking bench, prints `ALL TESTS PASSED: N checks, 0 errors` |

The bench must check: reset state (face 0, LEDs off); LFSR never 0 over 65,535 steps and repeats after exactly 65,535; flicker 1-6 while held; a bounce shorter than one tick is ignored; after release the face is 1-6 and stays put; the LED pattern for every face; and over 600 rolls each face appears 70-130 times.

```bash
verilator --lint-only -Wall --top-module dice6_top rtl/*.v && echo "LINT CLEAN"
```

```bash
iverilog -g2005 -Ptb_dice6.PRESC_BITS=4 -o sim/tb_rtl.vvp tb/tb_dice6.v rtl/*.v && vvp -n sim/tb_rtl.vvp | grep -E "PASSED|FAILED"
```

Expected: `LINT CLEAN`, then `ALL TESTS PASSED`.

## Step 2: chip top with pads

```bash
iverilog -g2005 -Ttyp -DCHIP_TOP -Ptb_dice6.PRESC_BITS=4 -o sim/tb_chip.vvp tb/tb_dice6.v rtl/*.v rtl/chip/*.v $C1D_V && vvp -n sim/tb_chip.vvp | grep -E "PASSED|FAILED"
```

Expected: `ALL TESTS PASSED` through the real OPAD04 / INVR05 models.

## Step 3: timing constraints

Write `syn/dice6_core.sdc` from `pwm8_spi/syn/pwm8_core.sdc`: keep `clk` at 100 ns (10 MHz), 10 ns input / output delay, 1.0 pF output load; delete the `SCLK` clock and its two clock-crossing exceptions; false-path `rst_n` and `roll` (both pass through synchronisers).

```bash
cat syn/dice6_core.sdc
```

## Step 4: routing abstract + synthesis

Same commands as pwm8-spi. The routing abstract is built from SCL's cell GDS and audited; the 19 cells that fail stay out of synthesis.

```bash
mkdir -p pnr/lef && python3 flow/snap_lef.py $C1D/lef/core_c1d.lef pnr/lef/core_c1d_snapped.lef && klayout -b -rd lefin=pnr/lef/core_c1d_snapped.lef -rd gds=$C1D/gds/core_c1d.gds -rd lefout=pnr/lef/core_c1d_gds.lef -r flow/gen_route_lef.py | tail -1
```

```bash
ALL=$(grep -oE "^(macro|MACRO) \S+" pnr/lef/core_c1d_gds.lef | awk '{print $2}' | grep -vE "^FILLER|^DELBUF" | paste -sd,); klayout -b -rd lef=pnr/lef/core_c1d_gds.lef -rd gds=$C1D/gds/core_c1d.gds -rd cells=$ALL -r flow/audit_route_lef.py > checks/lef_audit_all.txt; tail -1 checks/lef_audit_all.txt
```

Expected: `AUDIT: 19 of 62 cells with issues`.

Write `syn/synth_dice6_core.ys` from `pwm8_spi/syn/synth_pwm8_core.ys`: read `rtl/lfsr16.v`, `rtl/btn_sync.v`, `rtl/dice6_top.v`, `rtl/chip/dice6_core.v`; top `dice6_core`; output `syn/dice6_core_netlist.v`. Keep `dfflibmap`, the routable-lib `abc`, the NND301 techmap, the `select -assert-none` line and `hilomap`.

```bash
python3 syn/filter_lib.py $C1D/lib/c1d_core_typ.lib syn/dont_use_abc.txt syn/c1d_core_typ_routable.lib && yosys -q -l syn/synth.log syn/synth_dice6_core.ys && grep -cE "^\s+[A-Z][A-Z0-9]+ " syn/dice6_core_netlist.v && grep -c DFCL11 syn/dice6_core_netlist.v
```

Expected: no error, roughly 150-250 cells, about 40 DFCL11.

## Step 5: gate-level simulation

```bash
iverilog -g2005 -Ttyp -DCHIP_TOP -DGATE_LEVEL -Ptb_dice6.PRESC_BITS=16 -Ptb_dice6.ROLLS=4 -o sim/tb_gl.vvp tb/tb_dice6.v rtl/chip/dice6_chip.v syn/dice6_core_netlist.v tb/models/scl_tie_cells.v $C1D_V && vvp -n sim/tb_gl.vvp | grep -E "PASSED|FAILED"
```

Expected: `ALL TESTS PASSED`. Gate-level sim of the netlist synthesised with `PRESC_BITS=16` needs the bench to wait 65,536 clocks per tick: either run it (slow but fine, about 1 minute) or synthesise a second netlist with 4 for this check only.

## Step 6: library qualification block (about 1 minute)

```bash
CELLS=$(grep -oE '^\s*[A-Z][A-Z0-9]+ ' syn/dice6_core_netlist.v | sort -u | tr -d ' ' | paste -sd,),CDRI01,INVR02,INVR04,INVR06 flow/libtest/run_libtest.sh | tail -6
```

Expected: `DRC ... 0 violation(s)`, `OPENS 0`, `SHORTS 0`, `LVS: MATCH`. Do not route the chip until this is clean.

## Step 7: pad frame, floorplan, placement, clock tree, routing

The frame step swaps the 11 output pads from AIPAD00 to OPAD04 and labels their core-side pins.

```bash
flow/make_frame.sh flow/padmap_dice6_3mm.json && flow/run_drc.sh layout/frame/frame3mmx3mm_opad.gds checks/frame_drc | head -3
```

```bash
mkdir -p pnr/dice6_core && : > pnr/dice6_core/via_blockages.txt && RUN_TIMEOUT=3600 MEM=6g flow/run_pnr.sh flow/padmap_dice6_3mm.json
```

Expected: frame DRC 0, then `Number of violations = 0` and `OPENROAD exit code 0`. A design this small should route in a few minutes. If the router or Step 8 reports a metal2 spacing problem at one spot, add a `metal2 x1 y1 x2 y2` line to `via_blockages.txt` and rerun, as on pwm8-spi.

## Steps 8-10: core GDS, DRC, open/short, LVS, chip assembly

```bash
flow/after_route.sh core
```

Expected, in order: core DRC 0, `OPENS 0` / `SHORTS 0`, core `LVS: MATCH`, chip DRC 0, chip `LVS: MATCH`. The script stops at the first failure; rerun a later stage with `flow/after_route.sh chip|signoff|final`.

## Step 11: sign-off

```bash
flow/run_signoff.sh flow/padmap_dice6_3mm.json
```

Expected: three STA lines (min / typ / max) with TNS 0.0 and positive setup and hold slack, then `ALL TESTS PASSED` in the post-layout SDF simulation at all three corners. Expect large setup slack (acc4cpu had about +75 ns at 100 ns).

## Step 12: submission package

Needs your Silicon No. and its GDS block from NIELIT, saved as `gds/OS0xxx.gds`. Place the block and art where acc4cpu had them in the same frame (NIELIT accepted that layout): block at its own origin, art at (576.5, 431). Reuse the monkey or make new art with `flow/make_art.py`.

```bash
ART=layout/art/dice6_art.gds ART_X=576.5 ART_Y=431 flow/finalize.sh OS0xxx dice6 v1 gds/OS0xxx.gds
```

```bash
klayout -b -rd gds=submission/OS0xxx_dice6_$(date +%d%m%Y)_v1.gds -rd lyp=$KTECH/scl_c1d.lyp -rd out=$PWD/images/1_chip -r flow/render_images.py
```

Expected: DRC 0 of 72 rules, `LVS: MATCH`, the MD5 file in `submission/`, chip images in `images/1_chip/`. Check that layer 999 holds at most 2 polygons (NIELIT's rule).

## Things only you can do

- [ ] Request a Silicon No. for `dice6` on eChipHub and download its GDS block
- [ ] Check eChipHub for a DRC deck newer than `c1d_drc.drc` v1.1 before Step 12
- [ ] Fill and sign the tapeout form (reuse pwm8-spi's values: same tools and versions)
- [ ] Decide the board LED drive: check OPAD04's output current in SCL's pad datasheet; use a 1 kΩ series resistor per LED, or drive the LEDs through transistors
- [ ] Upload GDS, signed form, DRC report and MD5 before the shuttle deadline

## Progress

- [ ] Project setup
- [ ] Step 1: RTL, lint, RTL sim
- [ ] Step 2: chip-top sim
- [ ] Step 3: SDC
- [ ] Step 4: routing abstract + synthesis
- [ ] Step 5: gate-level sim
- [ ] Step 6: library test
- [ ] Step 7: frame + P&R
- [ ] Steps 8-10: DRC / LVS
- [ ] Step 11: sign-off
- [ ] Step 12: package

If a step's result differs from what is written here, stop and send me the output.
