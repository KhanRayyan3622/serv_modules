# Conversion Tracker: serv_ctrl

## Task: Preparation

### Module Summary
- Module: `serv_ctrl`
- Parameters: `RESET_STRATEGY` (string: "MINI"/"NONE"), `RESET_PC` (32-bit), `WITH_CSR` (0/1), `W` (1 or 4), `B=W-1`
- Clock: `clk` (already correctly named — no change needed)
- Reset: `i_rst` (positively asserted, synchronous) — used in `always @(posedge clk)`
- No external includes; module is self-contained
- No tri-states

### Issues Noted
- **Tabs**: 27 lines contain tab characters — to be handled in Task: No Tabs
- **`initial` block**: `initial if (RESET_STRATEGY == "NONE") o_ibus_adr = RESET_PC;` — simulation-only initialization; not directly TL-Verilog compatible. Relevant only when RESET_STRATEGY=="NONE".
- **Generate blocks** (3 total — to be simplified in Task: Simplify Code Generation):
  1. `if (W==1) / else if (W==4)` — assigns `plus_4`
  2. `if (|WITH_CSR)` + nested `if (W==1)/else if (W==4)` — assigns `new_pc`
  3. `if (W>1)` — assigns upper bits of `pc_plus_offset_aligned`, `pc_plus_offset_cy_r_w`, `pc_plus_4_cy_r_w`
- **Split vector assignments** (to be handled in Task: Eliminate Split Assignments):
  - `pc_plus_offset_aligned[B:1]` and `pc_plus_offset_aligned[0]` assigned separately
  - `pc_plus_offset_cy_r_w[B:1]` and `pc_plus_offset_cy_r_w[0]` assigned separately
  - `pc_plus_4_cy_r_w[B:1]` and `pc_plus_4_cy_r_w[0]` assigned separately
- **`i_pc_en` clock enable**: functionally gates updates to `o_ibus_adr`, `pc_plus_4_cy_r`, `pc_plus_offset_cy_r` — will use TL-Verilog `?$i_pc_en` when-condition
- No asynchronous reset; no reset synchronizer needed
- No changes to `prepared.sv` required

### Parameter Sets
| Config file | W | WITH_CSR | Rationale |
|-------------|---|----------|-----------|
| fev_full.eqy (default) | 1 | 1 | Default; W==1 and CSR branches |
| fev_full_W4_CSR1.eqy | 4 | 1 | W==4 generate branches (plus_4, new_pc upper bits) |
| fev_full_W1_CSR0.eqy | 1 | 0 | No-CSR generate branch (new_pc else path) |
| fev_full_W4_CSR0.eqy | 4 | 0 | W==4 + no-CSR combination |

### FEV Results
| Task | fev.sh result |
|------|--------------|
| Preparation | PASS (0: All FEV runs successful) |
| Signal Matching | PASS (0: All FEV runs successful) |
| Parameters | PASS (0: All FEV runs successful — 4 configs) |
| No Tabs | PASS (0: All FEV runs successful — 8-space tabs) |
| Reset and Clock | PASS — clk already correct; added wire reset = i_rst; replaced i_rst in always block with reset |
| Simplify Code Generation | PASS — eliminated block1 (plus_4 W==1/W==4) and block2 (new_pc WITH_CSR+W==1/W==4) via intermediates+ternary. Block3 (W>1, [B:1] upper-bit assigns) kept — cannot remove since [B:1] is invalid for W=1 (M5 parameterization required). |
| Eliminate Split Assignments | PASS — moved [0] assigns inside the W>1 generate block; added else (W=1) branch with scalar assigns. W>1 uses concatenation {upper[B:1], lower[0]}. No remaining split assignments. |
| If/Else and Case to Ternary | PASS — converted initial if and always o_ibus_adr nested if/else to ternary. pc_plus_4_cy_r and pc_plus_offset_cy_r were already unconditional. |
| Procedural For Loops | PASS (no-op — no for loops in module) |
| Eliminate Always Comb | PASS (no-op — no always_comb; only always @(posedge clk)) |
| Procedural For Loops | PASS (no-op) |
| TLV File Format | PASS — added \m5_TLV_version header, moved module body into \|default @0 \SV_plus at 12-space indent; added whitespace around all operators; SandPiper processed TLV successfully. |
| Define M5 Configurations | PASS — 2 configs: W1 (cond_w_gt_1=0, default) and W4 (cond_w_gt_1=1). fev_full_W1_CSR0→wip_W1.sv, fev_full_W4_*→wip_W4.sv. |
| Configure Using M5 | PASS — replaced generate if (W>1)/else with m5_if_eq_block(m5_cond_w_gt_1, 0, ...). Two-step incremental (if(1) then flatten). No generate blocks remain. |
| Eliminate Multiple Assignments | PASS (no-op — all signals assigned once; pc_plus_* signals in mutually exclusive M5 branches) |
| Name Generate Blocks | PASS (no-op — no generate for loops; all generate blocks eliminated) |
| Naming Conventions | PASS — renamed 7 signals (pc_plus_4→pc_plus4, etc.); added fev.eqy match lines for incremental FEV. rename_sigs.py unavailable (requires Python 3.12+, have 3.11). |
| Signal Assignments to TLV Pipesignal Assignments | PASS — converted all assign/$signal/$port. o_ibus_adr kept in \SV_plus always block (output reg port). Match sections use DEFAULT_*_a0 SandPiper names. W4 configs use state-only matches (intermediate pc_plus_offset_aligned merged by Yosys into o_bad_pc causing partition mismatch). |
| For Loop Assignments to TLV Scoped Assignments | PASS (no-op — no for loops or genvar) |
| Non-vector Signals | PASS (no-op — no struct/union/signed types). Remaining \SV_plus: initial block (exception) and always @(posedge clk) for o_ibus_adr (output reg port, SandPiper cannot convert <<1*port). |
| Convert Remaining Signals to Pipesignals | PASS (no-op — all internal signals already converted; o_ibus_adr is a module port, not internal) |
| Review Commenting and Structure | PASS (no-op — structure and comments well-aligned with prepared.sv; all original comments preserved) |
| Consolidate the SV-TLV Interface | PASS — 16 input pipesignals created; output section at bottom. Deviation: o_ibus_adr in SV_plus always block still references port directly (self-referencing registered output cannot be avoided). |
