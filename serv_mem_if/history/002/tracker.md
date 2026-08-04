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
## Task: No Tabs
## Task: Reset and Clock
## Task: Simplify Code Generation
## Task: Eliminate Split Assignments
## Task: If/Else and Case to Ternary
## Task: Procedural For Loops
## Task: Eliminate Always Comb
