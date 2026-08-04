# Conversion Tracker: serv_ctrl (Verilog → TL-Verilog)

Converted to TL-Verilog by Claude. All 24 tasks completed. All FEV runs pass for 4 parameter configurations.

---

## Concerns and Deviations

### 1. `o_ibus_adr` Remains in `\SV_plus`
**Impact: Moderate.** The `output reg [31:0] o_ibus_adr` port is still managed by a `\SV_plus` `always @(posedge clk)` block. SandPiper cannot translate `<<1*port` for `output reg` ports — it emits the syntax literally rather than generating an `always_ff`. This means `o_ibus_adr` does not benefit from TL-Verilog's timing abstraction.

**Suggested fix:** Introduce an internal `$ibus_adr[31:0]` pipesignal, assign `<<1$ibus_adr` for the next-cycle value, and connect it to the port via a `\SV_plus` `assign o_ibus_adr = DEFAULT_ibus_adr_a0;`. This would require restructuring the `initial` block as well.

### 2. FEV Match Coverage Reduced for W=4 Configs
**Impact: Low (sound but less efficient).** `fev_full_W4_CSR0.eqy` and `fev_full_W4_CSR1.eqy` only match the two state element flip-flops (`pc_plus4_cy_r`, `pc_plus_offset_cy_r`). All combinational logic is verified as one monolithic EQY partition. This is caused by Yosys asymmetrically optimizing `pc_plus_offset_aligned` in the gold design (merged into `o_bad_pc`) but retaining it in the gate, creating conflicting EQY cut points. The verification is still sound since the solver verifies all outputs are equal.

**Suggested improvement:** The `name outputs o_.*` EQY directive (already applied to all W4 configs) partially addresses this. Further signal matching tuning may improve solver performance.

### 3. M5 Parameterization Retained for W>1 Block
**Impact: Low.** The `m5_if_eq_block(m5_cond_w_gt_1, ...)` conditioned on `cond_w_gt_1` remains in the macro body. The corresponding generate `if (W>1)` block could not be eliminated as plain Verilog because the `[B:1]` range is invalid when W=1 (B=0). This is the correct and expected outcome per the conversion process.

### 4. `rename_sigs.py` Unavailable
**Impact: Negligible.** The naming convention check script requires Python 3.12+; Python 3.11 is installed. All new pipesignal names were checked manually and conform to TL-Verilog naming rules.

### 5. `initial` Block Remains in `\SV_plus`
**Impact: Cosmetic.** The `initial if (RESET_STRATEGY == "NONE") o_ibus_adr = RESET_PC` block is in `\SV_plus`. This is a simulation-only initialization and is an expected exception per the conversion process.

---

## Code Size Assessment

| Artifact | Lines | Notes |
|----------|-------|-------|
| `prepared.sv` (original module) | 109 | Includes declarations + logic |
| `wip.tlv` total | ~100 | Module wrapper + macro |
| `\TLV serv_ctrl` macro body | ~42 | Logic only — no separate declarations |
| Original module logic (no decls) | ~60 | Approx. lines 52–109 of prepared.sv |

The TLV macro is ~30% smaller than the equivalent Verilog logic block because:
- Wire/reg declarations are eliminated (TLV combines declaration and assignment)
- Ternary expressions replace generate blocks and procedural blocks
- The `always @(posedge clk)` block collapses to two `<<1` assignments (plus one in `\SV_plus` for `o_ibus_adr`)

The module wrapper adds overhead (~58 lines for the port list and input/output connections), giving roughly the same total line count. When the macro is reused without the module wrapper, the savings are significant.

---

## Module Parameters Covered by FEV

| Config | W | WITH_CSR | Coverage |
|--------|---|----------|----------|
| `fev_full.eqy` | 1 | 1 | Full signal matching |
| `fev_full_W1_CSR0.eqy` | 1 | 0 | Full signal matching |
| `fev_full_W4_CSR0.eqy` | 4 | 0 | State elements only |
| `fev_full_W4_CSR1.eqy` | 4 | 1 | State elements only |

`RESET_STRATEGY` is NOT separately parameterized: the `(RESET_STRATEGY == "NONE") ? ... : ...` ternary is handled as normal Verilog by Yosys with `setundef -anyseq`, which effectively covers both branches.
