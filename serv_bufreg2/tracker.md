# Conversion Tracker: serv_bufreg2

Converted to TL-Verilog by Claude. All FEV runs passed (history/000–026). Final result: `wip.tlv`.

---

## Infrastructure Notes

- `desktop_agent_verilog_conversion` helper package absent from environment. Manually constructed `scripts/fev.sh`, `scripts/no_tabs.py`, `scripts/rename_sigs.py`, `scripts/get_task.py` as functional equivalents. Toolchain: `sandpiper-saas` (cloud) + `eqy` + `yosys`.
- FEV strategy: `use sat; depth 10` with `[collect *] group *` (monolithic proof) in all configs. Grouping was required after Task 22 when output ports (`o_op_b`, `o_dat`) ceased to be direct cut points in the gate model.
- Match section updated from original Verilog signal names to SandPiper-generated `DEFAULT_*_a0` names after Task 17.

---

## Concerns and Deviations

### Unverified Changes (FEV Limitations)
None — all changes from `prepared.sv` to `wip.tlv` are FEV-verified via the chain of intermediate checkpoints.

### Clock and Reset
- Clock: `i_clk` bridged to `clk` via `wire clk = i_clk;` in `\SV` block (FEV-verified).
- **No reset input**. All state (dhi, dlo) is controlled purely by functional enables (`en_dhi`, `en_dat`). The state is not reset to a known value by a reset signal, which means FEV relies on inductive proof without reset initialization. This is acceptable since EQY matches the state elements by name between gold and gate, providing correlated initialization.

### Generate Block / M5 Conditioning
- The `generate if (W==1) / else if (W==4)` block for `cnt_next` could not be eliminated via ternary (Task 6). The W==1 branch produces `{o_op_b, dhi[7], dhi[5:0]-6'd1}` (width W+7=8 bits for W=1), while the W==4 branch uses `o_op_b[3:2]` which is invalid for W=1.
- Resolved via M5 conditioning: `m5_if_eq_block(m5_cond_w_eq_1, 1, [...], [...])` in Task 13.
- Only two legal parameter values: W=1 and W=4. Other values leave `cnt_next` undriven (illegal in original Verilog). FEV covers both configs (fev_full.eqy for W=1, fev_full_W4.eqy for W=4).

### FEV Configuration Soundness
- All three EQY configs (`fev.eqy`, `fev_full.eqy`, `fev_full_W4.eqy`) use `group *` (monolithic proof) after Task 22. This is the heaviest but most conservative proof strategy — it proves the entire design simultaneously rather than partition-by-partition, avoiding cut-point asymmetry issues introduced by the SV-TLV interface consolidation.
- `fev_full.eqy` (W=1) and `fev_full_W4.eqy` (W=4) both provide state element matching via `DEFAULT_dhi_a0`/`DEFAULT_dlo_a0` entries in `[match]`, ensuring inductive proofs are state-correlated.

### Signal Naming (TLV Pipesignals)
- `o_q` → `$qq` (single-letter `q` violates TLV Rule 3: first two characters must be letters).
- `i_dat` → `$dat`, `o_dat` → `$dat_out` to avoid collision.
- `en_dat`, `en_dhi` are new intermediate signals introduced during Task 8 to factor common enable conditions — no counterparts in `prepared.sv`.

---

## Code Size Assessment

| File | Lines | Notes |
|------|-------|-------|
| `prepared.sv` | 99 | Original Verilog |
| `wip.tlv` | 135 | Final TL-Verilog |

The TLV macro body (≈70 lines) is roughly the same size as the original module body (≈70 lines). The TLV file is larger overall due to the M5 header, port-connection boilerplate, and macro framework. The logic itself did not grow: operator whitespace, M5 conditioning, and ternary conversion are all size-neutral or slightly more verbose, while the removal of `always` blocks, `generate`, and register declarations was offset by the new `en_dat`/`en_dhi` helpers.

---

## Further Optimization Opportunities

The following optimizations were not performed because they would constitute **functional changes** (cannot be FEV'd against `prepared.sv`):

1. **When conditions for clock gating**: The `en_dhi` and `en_dat` enables on `<<1$dhi` and `<<1$dlo` could be expressed as TLV `?$en_dhi` / `?$en_dat` when conditions, replacing the explicit recirculation (`... : $dhi`). This would allow synthesis tools to apply fine-grained clock gating. The recirculation is functionally equivalent and FEV-safe, but the when-condition form is idiomatic TLV.

2. **Pipeline stage refinement**: All logic is in `|default@0`. A future refactor could split into multiple pipeline stages if the design is integrated into a larger pipelined context.

3. **M5 parameterization**: The Verilog parameters `W` and `B` are passed through to synthesized Verilog. A future step could convert these to M5 defines, allowing SandPiper to elaborate each parameter configuration independently without the Verilog-level `generate` machinery.

4. **`$qq` rename**: `$qq` is a forced rename of `q` (Rule 3 violation). If this module's TLV macro is integrated elsewhere, a more meaningful name like `$q_out` might be preferred.
