# Conversion Tracker: serv_mem_if

## Task: Preparation

**Changes to prepared.sv:** None. Module is self-contained with no tick-includes, no submodule instantiations, no tri-states.

**Clock:** Input is `i_clk` (not `clk`). Will be aliased to `wire clk = i_clk;` in the Reset and Clock task.

**Reset:** No reset input. `signbit` register is uninitialized; it is updated only when `dat_valid` is asserted (functional clock gating). Both gold and gate start from the same uninitialized state, so FEV is unaffected.

**Clock gating/enabling:** `signbit` is gated by `dat_valid` — this is functionally required gating, not a don't-care.

**Parameters:** `WITH_CSR` (1-bit, default 1), `W` (default 1), `B = W-1` (derived). Parameter sets will be addressed in the Parameters task.

**FEV result:** PASS — `0: All FEV runs successful!` (history/002)

## Task: Signal Matching

**Changes:** Added `gold-match signbit signbit` and `gold-match dat_valid dat_valid` to `fev_full.eqy`. No changes to `wip.tlv`.

**FEV result:** PASS — `0: All FEV runs successful!` (history/002, shared with Preparation since wip.tlv unchanged)
## Task: Parameters

**Parameter sets defined:**
- Default (`fev_full.eqy`): WITH_CSR=1, W=1 — exercises `o_misalign` logic and 1-bit data path
- `fev_full_NO_CSR.eqy`: WITH_CSR=0 — `o_misalign` always 0
- `fev_full_W8.eqy`: W=8, B=7 — multi-bit data path (replication in `{W{...}}`, wider `i_bufreg2_q`/`o_rd`)

No generate `if` blocks, so match lists are identical across all configs.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/002)
## Task: No Tabs

**Changes:** Expanded all tabs to spaces in `wip.tlv`. `no_tabs.py` could not auto-detect tab width (scores too close: 4→38, 2/8→37); applied 4-space width manually using `expand -t4` which preserves the original visual alignment (parameter list and port alignment columns match the original).

**Deviation:** `no_tabs.py` did not replace tabs automatically (score margin < threshold). Used `expand -t4` consistent with the script's best-score choice.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/003)
## Task: Reset and Clock

**Changes:** Added `wire clk = i_clk;` in module body; updated `always @(posedge i_clk)` → `always @(posedge clk)`.

**Reset:** No reset input in this module. `signbit` is uninitialized but uses functional clock gating (`dat_valid`). No reset modifications needed.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/004)
## Task: Simplify Code Generation

**Changes:** None. No generate `if/else` chains or tick-ifdef/ifndef present in this module. Task is a no-op.

**FEV result:** PASS — all 3 configs (history/004, unchanged from Reset and Clock)
## Task: Eliminate Split Assignments

**Changes:** Merged four separate `assign o_wb_sel[3]`, `[2]`, `[1]`, `[0]` into one `assign o_wb_sel[3:0] = { ... }` concatenation. No intermediate signals needed (expressions are simple).

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/005)
## Task: If/Else and Case to Ternary

**Changes:** Converted the `if (dat_valid) signbit <= i_bufreg2_q[B];` (no else, implicit recirculation) to explicit ternary: `signbit <= dat_valid ? i_bufreg2_q[B] : signbit;`. No case statements present.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/006)
## Task: Procedural For Loops

**Changes:** None. No `for` loops in this module. Task is a no-op.

**FEV result:** PASS — all 3 configs (history/006, unchanged)
## Task: Eliminate Always Comb
