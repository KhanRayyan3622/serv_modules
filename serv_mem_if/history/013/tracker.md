# Conversion Tracker: serv_mem_if

Converted to TL-Verilog by Claude. All FEV runs passed. History checkpoints in `history/002`–`history/013`.

---

## Notable Design Observations

- **No reset.** `signbit` is uninitialized and updated only when `dat_valid` is high (functionally required gating). FEV is unaffected since both gold and gate start from the same unknown state. Any use of this module outside its proper context must ensure `signbit` reaches a valid state before its value matters.

- **Parameter `B = W-1` is derived.** The `fev_full_W8.eqy` config explicitly sets both `W=8` and `B=7` with `chparam`, since Yosys `chparam` does not re-evaluate dependent parameter defaults automatically.

- **`i_signed` renamed `$is_signed`** to avoid potential conflict with the Verilog `$signed()` casting function in TLV expression context.

- **`WITH_CSR` parameter used directly** in the `$misalign` TLV assignment expression (not via `*WITH_CSR`). This is a Verilog parameter (compile-time constant), not a runtime signal, so no `*` prefix is needed or appropriate in TLV context.

---

## Deviations from Task Instructions

- **No Tabs:** `no_tabs.py` could not auto-detect tab width (best score 38 vs second-best 37, margin below threshold). Applied 4-space expansion manually with `expand -t4`, consistent with the script's best-score choice. FEV confirmed equivalence.

- **Naming Conventions:** `rename_sigs.py -n -a` requires Python 3.12+; system has Python 3.11.2. Signal names verified compliant manually and via `test_identifier_name.sh`. Both `signbit` and `dat_valid` pass all three TLV naming rules.

- **Signal Assignments to TLV:** Initial `fev.eqy` match line used scope `|default/serv_mem_if<>0$signbit` (wrong). Corrected to `|default<>0$signbit` after SandPiper BAD-SCOPE error. FEV then passed.

- **`instructions/` directory missing.** The symlink `conv/instructions/` → `../instructions/` resolves to a non-existent directory. This makes `get_task.py` fail (used non-fatally in `record_history.sh`). No impact on `fev.sh` or the conversion itself — error messages in `fev.sh` reference the directory but don't read from it.

---

## FEV Coverage Assessment

Three parameter configurations tested:
- Default (`fev_full.eqy`): WITH_CSR=1, W=1 — exercises `o_misalign` logic and single-bit data path
- `fev_full_NO_CSR.eqy`: WITH_CSR=0 — verifies `o_misalign` is zero
- `fev_full_W8.eqy`: W=8, B=7 — verifies multi-bit data path and replication `{W{...}}`

Internal signals `signbit` and `dat_valid` matched in all full FEV configurations. The lack of reset means both designs explore the same uninitialised-state space; formal induction is sound in this case.

---

## Code Size and Quality Assessment

- **Original module (`prepared.sv`):** 53 lines (including module declaration, port list, logic)
- **TLV macro body (`\TLV serv_mem_if`):** 21 lines of logic (comparable, arguably cleaner)
- **Total `wip.tlv`:** 79 lines (includes TLV header, module declaration, input/output connections)

The TLV structure adds boilerplate (header, connections) but the macro body expresses the same logic more clearly:
- Clock gating (`signbit` with `dat_valid`) is now explicit recirculation `<<1$signbit = $dat_valid ? ... : $signbit;`
- Four split bit-select assigns for `o_wb_sel` are consolidated into one concatenation
- All combinational and sequential logic is clearly separated at `@0`

**Remaining potential optimizations** (not done — would change behavior or require non-FEV-verifiable changes):
- The `signbit` register could be given a reset using an added reset input, making the design more deterministic. This cannot be FEVed without a reset sequence.
- `WITH_CSR` could be made an M5 boolean condition, eliminating the Verilog parameter from logic and allowing full M5-based code construction for the two cases. This would require M5 configuration infrastructure not set up here (the "Define M5 Configurations" task was correctly skipped since no generate blocks exist, but could be revisited to push further).
