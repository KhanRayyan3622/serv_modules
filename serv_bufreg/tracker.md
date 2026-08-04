# Conversion Tracker: serv_bufreg

## Infrastructure Notes

- `prep.sh` was not present in this environment. All infrastructure was built manually.
- `fev.sh` updated to: accept SandPiper exit code 1 (warnings-only) as non-fatal; support M5 multi-config (from `config.json`).
- SandPiper 1.14-2022/10/10-beta-Pro (SaaS mode via sandpiper-saas 1.1.0).

---

## Issues and Deviations

### SandPiper Limitation: Dynamic Part-Select on TLV Pipesignals

SandPiper cannot parse `$pipesignal[{expr} +: W]` (dynamic part-select with `+:`) on a TLV pipesignal, even within `\SV_plus`. This affects the W=4 shift-register mux:

```sv
wire muxdata = {$data[W+B-1:0], $data_tail};
*o_q = $en ? muxdata[{1'b0, $shift_amount} +: W] : {W{1'b0}};
```

`muxdata` cannot be a TLV pipesignal (the consumer `muxout` would need `$muxdata[...+:...]` which triggers the error). **Workaround:** `muxdata` stays as a Verilog wire in `\SV_plus`; `*o_q` and `*o_lsb` are assigned in `\SV_plus` for the W=4 case, rather than in the consolidated output section at the end of `\TLV`.

### SandPiper `$$name[range]` in `\SV_plus` Creates Array Declarations

When using `wire [N:0] $$name[N:0] = ...;` syntax in `\SV_plus`, SandPiper emits `wire [N:0] DEFAULT_name_a0[N:0]` — treating the trailing `[N:0]` as an array dimension. This conflicts with the correct `logic [N:0] DEFAULT_name_a0;` in the gen.sv include. **Workaround:** use `assign $$name[range] = ...;` form (without `wire` keyword); or for `muxout`, inline the expression directly into `*o_q`.

### Split Assignment to `clr_lsb` (Missed in Task 7)

Originally found in Task 14 (Eliminate Multiple Assignments): `clr_lsb` had split assignments (`clr_lsb[0]` unconditionally, `clr_lsb[B:1]` in a generate block). Unified to `$clr_lsb[B:0] = {{B{1'b0}}, $cnt0 & $clr_lsb_in};` — valid for all W (zero-width replication when B=0).

### Clock and Reset

- Clock port `i_clk` renamed to `clk` via `wire clk = i_clk;` bridge.
- No reset signal — module has uninitialized state (`$cc_r`, `$data`) that reaches a known state naturally after the first operating cycles. FEV uses inductive equivalence so this is acceptable.

### No Tri-States

None found.

---

## FEV Coverage

All 3 FEV configurations pass at final state:

| Config | Files | W | Notes |
|--------|-------|---|-------|
| `fev.eqy` | `prepared.sv` vs `wip.sv` (→ `wip_W_1.sv`) | 1 | State matches: `cc_r`, `data` |
| `fev_full.eqy` | same | 1 | Full internal signal match |
| `fev_full_W4.eqy` | `prepared.sv` vs `wip_W_4.sv` | 4 | Also matches `lsb`, `data_tail`, `shift_amount`, `muxdata`; `muxout` → `gold-nomatch` |

The `muxout` gold-nomatch is sound: `muxout` was inlined into the `*o_q` assignment so there is no named gate signal. FEV proves output equivalence via `o_q`.

---

## Code Size Assessment

| Metric | prepared.sv | wip.tlv (macro body) |
|--------|------------|---------------------|
| Lines (total) | 95 | 108 |
| Lines (macro body only) | ~60 | ~36 |

The TLV macro body is roughly 40% smaller than the original, primarily because:
- Procedural `always @(posedge clk)` blocks replaced by `<<1$signal` assignments
- Split and conditional partial assignments unified into single ternary expressions
- Generate blocks replaced by M5 `m5_if_eq_block` (2 lines each vs 10+ for generate)
- Signal declarations eliminated (pipesignal system infers declarations)

The total file is slightly larger due to the module wrapper and input/output connection sections.

---

## Obstacles to Further Optimization

1. **Dynamic Part-Select**: `$shift_amount` is used in a dynamic part-select `muxdata[{1'b0, $shift_amount} +: W]`. This cannot be expressed natively in TLV. Further optimization (e.g., replacing the mux with a priority encoder in TLV) would require functional changes not covered by this FEV-preserved conversion.

2. **M5 Conditioning**: Two M5 configurations (W=1 and W=4) produce entirely different logic. Further refactoring toward a single code path would require unifying the two hardware approaches (serial shift register vs. parallel shift-with-tail), which is a functional/architectural change.

3. **Clock Gating**: `$en` is functional clock gating. TLV `?$en` when-conditions could be applied, but this would change the power profile. Not attempted to preserve functional equivalence under FEV.

---

## Suggested Further Work

- **When Conditions**: Apply `?$en` TLV when-conditions to the state registers (`<<1$cc_r`, `<<1$data`, `<<1$lsb`, `<<1$data_tail`). This would produce fine-grained clock gating. Requires swapping gold/gate in FEV since this adds DONT-CAREs. See the "When Conditions" task in conversion_tasks.md.
- **Pipeline Stages**: If desired, signals could be spread across pipeline stages. Currently all logic is in `@0`.
- **M5 Parameterization for W**: The M5 `cond_w_eq_1` boolean could be made available as a macro parameter, enabling TLV macro reuse across W=1 and W=4 instances.
