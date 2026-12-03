# dice6 submission package (OS0188, v1)

Built 25-11-2026 by `flow/finalize.sh OS0188 dice6 v1 gds/OS0188.gds` with the Silicon No. block at (314.9, 349.9) µm.
Form values and evidence: `../FORM_VALUES.md`.

| File | What |
|---|---|
| `OS0188_dice6_25112026_v1.gds` | chip GDS, top cell OS0188, 3 mm x 3 mm, 507976 bytes |
| `..._drc.txt` | DRC, SCL C1D deck: 72 rules, 0 violations |
| `..._lvs.log` | LVS: netlists match |
| `..._gds_rules.txt` | SCL GDS rules. The grid line reads FAIL, but all 2,260 off-grid vertices are in SCL-supplied cells (block, library, pads, frame); 0 are in our geometry (`../checks/grid/offgrid_points_v1.csv`) |
| `..._md5.txt` | md5sum of the GDS (`f92991610b87f8830b6d7d0e169d4bd0`) |

Upload the GDS, the DRC report, the MD5 file and the signed form. Check eChipHub for a DRC deck newer than
`c1d_drc.drc` (04-09-2026) first. The old OS0000 placeholder files were moved to the Trash.
