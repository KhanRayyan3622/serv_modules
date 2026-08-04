# Conversion Tracker: serv_mem_if

## Task: Preparation

**Changes to prepared.sv:** None. Module is self-contained with no tick-includes, no submodule instantiations, no tri-states.

**Clock:** Input is `i_clk` (not `clk`). Aliased to `wire clk = i_clk;` in the Reset and Clock task.

**Reset:** No reset input. `signbit` register is uninitialized; updated only when `dat_valid` is asserted (functional clock gating). Both gold and gate start from the same uninitialized state, so FEV is unaffected.

**Clock gating/enabling:** `signbit` is gated by `dat_valid` — functionally required gating, not a don't-care.

**Parameters:** `WITH_CSR` (1-bit, default 1), `W` (default 1), `B = W-1` (derived).

**FEV result:** PASS — `0: All FEV runs successful!` (history/002)

## Task: Signal Matching

**Changes:** Added `gold-match signbit signbit` and `gold-match dat_valid dat_valid` to `fev_full.eqy`. No changes to `wip.tlv`.

**FEV result:** PASS — `0: All FEV runs successful!` (history/002, unchanged wip.tlv)

## Task: Parameters

**Parameter sets defined:**
- Default (`fev_full.eqy`): WITH_CSR=1, W=1
- `fev_full_NO_CSR.eqy`: WITH_CSR=0 — `o_misalign` always 0
- `fev_full_W8.eqy`: W=8, B=7 — multi-bit data path

No generate `if` blocks, so match lists are identical across all configs.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/002)

## Task: No Tabs

**Changes:** Expanded all tabs to spaces in `wip.tlv`.

**Deviation:** `no_tabs.py` could not auto-detect tab width (scores too close: 4→38, 2/8→37). Applied 4-space width manually using `expand -t4`, consistent with the script's best-score choice and preserving original visual alignment.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/003)

## Task: Reset and Clock

**Changes:** Added `wire clk = i_clk;` in module body; updated `always @(posedge i_clk)` → `always @(posedge clk)`.

**Reset:** No reset input in this module. No reset modifications needed.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/004)

## Task: Simplify Code Generation

**Changes:** None. No generate `if/else` chains or tick-ifdef/ifndef present. Task is a no-op.

**FEV result:** PASS — all 3 configs (history/004, unchanged)

## Task: Eliminate Split Assignments

**Changes:** Merged four separate `assign o_wb_sel[3]`, `[2]`, `[1]`, `[0]` into one `assign o_wb_sel[3:0] = { ... }` concatenation.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/005)

## Task: If/Else and Case to Ternary

**Changes:** Converted `if (dat_valid) signbit <= i_bufreg2_q[B];` (implicit recirculation) to explicit ternary: `signbit <= dat_valid ? i_bufreg2_q[B] : signbit;`.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/006)

## Task: Procedural For Loops

**Changes:** None. No `for` loops present. Task is a no-op.

**FEV result:** PASS — all 3 configs (history/006, unchanged)

## Task: Eliminate Always Comb

**Changes:** None. No `always_comb` or non-edge-triggered `always` blocks. Task is a no-op.

**FEV result:** PASS — all 3 configs (history/006, unchanged)

## Task: TLV File Format

**Changes:** Added TLV header (`\m5_TLV_version`, `\m5 use(m5-1.0)`). Module declaration and `wire clk = i_clk;` remain in `\SV`. Module body moved into `\TLV |default @0 \SV_plus` at 12-space base indent. `endmodule` in trailing `\SV`. Operator spacing added: `! i_bytecnt[1]`, `! i_lsb[1]`, `o_wb_sel[3 : 0]`.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/007)

## Task: Define M5 Configurations

**Changes:** Skipped — no generate `if` blocks and no tick-ifdef/ifndef present.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Configure Using M5

**Changes:** Skipped — prerequisite (Define M5 Configurations) was skipped.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Eliminate Multiple Assignments

**Changes:** None. Each signal has exactly one assignment. No multiple-assignment constructs present.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Name Generate Blocks

**Changes:** None. No generate `for` loops present. Task is a no-op.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Naming Conventions

**Changes:** None. `signbit` and `dat_valid` are already TLV-compliant. Verified via `test_identifier_name.sh`.

**Deviation:** `rename_sigs.py -n -a` requires Python 3.12+; system has 3.11.2. Compliance confirmed via `test_identifier_name.sh` instead.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Signal Assignments to TLV Pipesignal Assignments

**Changes:** Converted `wire dat_valid = ...` → `$dat_valid = ...;`. Converted `always @(posedge clk) signbit <= ...` → `<<1$signbit = $dat_valid ? *i_bufreg2_q[B] : $signbit;`. Module output assignments remain in `\SV_plus` with `*` prefixes. Removed `reg`/`wire` declarations for converted signals. Added `gold-match signbit |default<>0$signbit` to `fev.eqy`.

**Deviation:** Initial attempt used wrong scope path `|default/serv_mem_if<>0$signbit`; corrected to `|default<>0$signbit` after SandPiper BAD-SCOPE error.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/010)

## Task: For Loop Assignments to TLV Scoped Assignments

**Changes:** None. No `for` loops present. Task is a no-op.

**FEV result:** PASS — all 3 configs (history/010, unchanged)

## Task: Non-vector Signals

**Changes:** None. All signals are standard bit-vectors or booleans. No complex types.

**FEV result:** PASS — all 3 configs (history/010, unchanged)

## Task: Convert Remaining Signals to Pipesignals

**Changes:** None. All internal signals (`dat_valid`, `signbit`) were converted in the prior task. Remaining `\SV_plus` content is module output assignments (interface signals, not subject to this task).

**FEV result:** PASS — all 3 configs (history/010, unchanged)

## Task: Review Commenting and Structure

**Changes:** None. All comments from `prepared.sv` preserved verbatim. Signal order within `\SV_plus` matches `prepared.sv`. Natural reordering: `$dat_valid` before `<<1$signbit` in TLV (the latter depends on the former).

**FEV result:** PASS — all 3 configs (history/010, unchanged)

## Task: Consolidate the SV-TLV Interface

**Changes:** Added input pipesignal connections at top of `\TLV` (`$bytecnt`, `$lsb`, `$is_signed`, `$word`, `$half`, `$mdu_op`, `$bufreg2_q`). All logic converted to use pipesignals only — no `*i_xxx` in logic expressions. Created output pipesignals `$rd[B:0]`, `$wb_sel[3:0]`, `$misalign`. Added output connections at bottom (`*o_rd = $rd`, etc.). `\SV_plus` block eliminated entirely. Renamed `i_signed` → `$is_signed` to avoid potential keyword conflict.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/011)

**Changes:** None. All comments from `prepared.sv` preserved verbatim. Signal order within `\SV_plus` matches `prepared.sv`. Natural reordering: `$dat_valid` before `<<1$signbit` in TLV (the latter depends on the former).

**FEV result:** PASS — all 3 configs (history/010, unchanged)
