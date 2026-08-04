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

**Changes:** None. No `always_comb` or non-edge-triggered `always` blocks. The only `always` block is `always @(posedge clk)` (correctly edge-triggered). Task is a no-op.

**FEV result:** PASS — all 3 configs (history/006, unchanged)

## Task: TLV File Format

**Changes:** Added `\m5_TLV_version 1d: tl-x.org` / `\m5 use(m5-1.0)` / `\SV` header. Module declaration and `wire clk = i_clk;` remain in `\SV`. Module body moved into `\TLV |default @0 \SV_plus` at 12-space base indent. `endmodule` in trailing `\SV`. Operator spacing added: `! i_bytecnt[1]`, `! i_lsb[1]`, `o_wb_sel[3 : 0]`.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/007)

## Task: Define M5 Configurations

**Changes:** Skipped per task instructions — no generate `if` blocks and no tick-ifdef/ifndef in this module.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Configure Using M5

**Changes:** Skipped — prerequisite (Define M5 Configurations) was skipped.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Naming Conventions

**Changes:** None. `signbit` and `dat_valid` are already TLV-compliant (lowercase, letter-only tokens, 2-letter start), verified via `test_identifier_name.sh`. No generate block names to rename.

**Deviation:** `rename_sigs.py -n -a` requires Python 3.12+, system has 3.11.2. Compliance confirmed via `test_identifier_name.sh` instead.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Signal Assignments to TLV Pipesignal Assignments

**Changes:** Converted `wire dat_valid = ...` → `$dat_valid = ...;` (TLV pipesignal). Converted `always @(posedge clk) signbit <= ... ` → `<<1$signbit = $dat_valid ? *i_bufreg2_q[B] : $signbit;` (TLV pipesignal with recirculation). Module output assignments (`o_rd`, `o_wb_sel`, `o_misalign`) remain in `\SV_plus` with `*` prefixes on all Verilog signals. Removed `reg` and `wire` declarations for converted signals. Added `gold-match signbit |default<>0$signbit` to `fev.eqy` to match state element.

**Deviation:** Initial attempt used wrong scope path `|default/serv_mem_if<>0$signbit`; corrected to `|default<>0$signbit` after SandPiper BAD-SCOPE error.

**FEV result:** PASS — all 3 configs `0: All FEV runs successful!` (history/010)

## Task: For Loop Assignments to TLV Scoped Assignments

**Changes:** None. No `for` loops in this module. Task is a no-op.

**FEV result:** PASS — all 3 configs (history/010, unchanged)

## Task: Non-vector Signals

**Changes:** None. All signals are standard bit-vectors or booleans — no `struct`, `union`, `enum`, `signed`, or other complex types.

**FEV result:** PASS — all 3 configs (history/010, unchanged)

## Task: Convert Remaining Signals to Pipesignals

**Changes:** None. All internal signals (`dat_valid`, `signbit`) were converted in the prior task. The only remaining Verilog signals in `\SV_plus` are module outputs assigned with `*` prefix, which are interface signals not subject to this task.

**FEV result:** PASS — all 3 configs (history/010, unchanged)

**Changes:** None. Internal signals `signbit` and `dat_valid` are already TLV-compliant (lowercase, letters-only tokens, 2-letter start). Verified via `test_identifier_name.sh`. No generate block names to rename.

**Deviation:** `rename_sigs.py -n -a` could not run — requires Python 3.12+, system has 3.11.2. Compliance verified manually and via `test_identifier_name.sh`.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Eliminate Multiple Assignments

**Changes:** None. Each signal (`signbit`, `dat_valid`, `o_rd`, `o_wb_sel`, `o_misalign`) has exactly one assignment. No multiple-assignment constructs present.

**FEV result:** PASS — all 3 configs (history/007, unchanged)

## Task: Name Generate Blocks

**Changes:** None. No generate `for` loops present. Task is a no-op.

**FEV result:** PASS — all 3 configs (history/007, unchanged)
