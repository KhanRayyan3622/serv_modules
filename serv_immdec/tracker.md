# Conversion Tracker: serv_immdec

## Preparation

### Module Overview
- Module: `serv_immdec` (SERV serial RISC-V immediate decoder)
- License: ISC
- Parameters: `SHARED_RFADDR_IMM_REGS` (default 1), `W` (default 1)
- Clock: `i_clk` (not `clk`; bridge `wire clk = i_clk;` added in Reset/Clock task)
- Reset: **None** — no reset input exists; all flip-flops start in unknown state

### Libraries / External Dependencies
No `\`include` or external file dependencies. Module is self-contained.

### Latch-Based Design
All flip-flops are triggered by `posedge i_clk`. No falling-edge or latch-based logic.

### Clock Gating / Enabling
The signals `i_wb_en` and `i_cnt_en` (and combined `i_wb_en | i_cnt_en`) act as
**functional** enables within `always @(posedge i_clk)` blocks. These are NOT
power-only clock gates — they are functionally required (the state machines
only advance or load on these conditions). They cannot be treated as DONT-CARE.

### No Tri-States
No tri-state logic found. No issues.

### No Reset
The module has no reset signal. EQY handles this via internal state matching
(both gold and gate states are assumed to correspond). This is acceptable for FEV
as long as signal names match between gold and gate.

### Generate Block Structure
Two levels of generate `if` conditioning:
1. `if (W == 1)` → `gen_immdec_w_eq_1` vs `else` → `gen_immdec_w_eq_4`
2. (Within W==1) `if (SHARED_RFADDR_IMM_REGS)` → `gen_shared_imm_regs`
   vs `else` → `gen_separate_imm_regs`

### Split Output Assignments (W≠1 branch)
In the `gen_immdec_w_eq_4` block, `o_csr_imm` is assigned bit by bit:
`o_csr_imm[3]=i18`, `o_csr_imm[2]=i17`, `o_csr_imm[1]=i16`, `o_csr_imm[0]=i15`.
Similarly `o_imm[3..0]` are individually assigned.
These will need to be consolidated in the "Eliminate Split Assignments" task.

## Signal Matching

Added the following `gold-match` entries to `fev_full.eqy` (default params W=1, SHARED_RFADDR_IMM_REGS=1):

| Gold signal | Gate signal (initially same) |
|---|---|
| `gen_immdec_w_eq_1.imm31` | `gen_immdec_w_eq_1.imm31` |
| `gen_immdec_w_eq_1.imm19_12_20` | `gen_immdec_w_eq_1.imm19_12_20` |
| `gen_immdec_w_eq_1.imm7` | `gen_immdec_w_eq_1.imm7` |
| `gen_immdec_w_eq_1.imm30_25` | `gen_immdec_w_eq_1.imm30_25` |
| `gen_immdec_w_eq_1.imm24_20` | `gen_immdec_w_eq_1.imm24_20` |
| `gen_immdec_w_eq_1.imm11_7` | `gen_immdec_w_eq_1.imm11_7` |
| `gen_immdec_w_eq_1.signbit` | `gen_immdec_w_eq_1.signbit` |

No wip.tlv changes. FEV PASS.

## Parameters

Three FEV parameter configurations created (all passed FEV with wip.tlv == prepared.sv):

| Config file | W | SHARED_RFADDR_IMM_REGS | Notes |
|---|---|---|---|
| `fev_full.eqy` (default) | 1 | 1 | `gen_immdec_w_eq_1` + `gen_shared_imm_regs`; 7 internal signals |
| `fev_full_W1_SHARED0.eqy` | 1 | 0 | `gen_immdec_w_eq_1` + `gen_separate_imm_regs`; 10 internal signals (adds rd_addr, rs1_addr, rs2_addr) |
| `fev_full_W4.eqy` | 4 | 1 | `gen_immdec_w_eq_4`; 31 internal signals (individual i7..i31, i7_2, i20_2, rd_addr, rs1_addr, rs2_addr) |

Note: W=4 tested as the representative W≠1 case. SHARED_RFADDR_IMM_REGS is not meaningful for W≠1 (no sub-generate).

## Reset and Clock

- Added `wire clk = i_clk;` inside the module (after port list), before `generate`.
- Replaced all 3 `always @(posedge i_clk)` with `always @(posedge clk)`.
- No reset signal in the module; no reset changes needed.
- FEV passed all 3 configs.

## No Tabs

Ran `no_tabs.py` with 3-space tab expansion. All tabs replaced with spaces. FEV passed all 3 configs.

## Remaining Generate If Conditions (after Simplify Code Generation)

**No simplification possible.** Both generate `if` chains are poor candidates:

1. **`if (W == 1)` / `else`** — The two branches (`gen_immdec_w_eq_1` vs `gen_immdec_w_eq_4`)
   use entirely different signal sets. No RHS expression from one branch can be compiled
   in the other. Cannot be merged.

2. **`if (SHARED_RFADDR_IMM_REGS)` / `else`** (within W==1) — Functionally different behavior:
   - Priority of `i_wb_en` vs `i_cnt_en` differs for `imm7` (and others) when both are
     simultaneously asserted: SHARED=1 gives `i_wb_en` priority (ternary); SHARED=0 gives
     `i_cnt_en` priority (last non-blocking assignment wins).
   - `i_immdec_en` gates cnt_en updates in SHARED=1 but not in SHARED=0.
   - No single always block can correctly model both behaviors.

**Conditions to be parameterized with M5:**
- `cond_w_eq_1`: true when `W == 1`
- `cond_shared_rfaddr_imm_regs`: true when `SHARED_RFADDR_IMM_REGS` is nonzero (within cond_w_eq_1 scope)

## Eliminate Split Assignments

Split assignments consolidated in `gen_immdec_w_eq_4` (W≠1) branch:
- `o_csr_imm`: 4 separate bit assigns → single `assign o_csr_imm = {i18, i17, i16, i15};`
- `o_imm`: 4 separate bit assigns → single concatenation assign

No split assignments existed in the W==1 branch. FEV passed all 3 configs.

## If/Else and Case to Ternary

Converted all 3 `always @(posedge clk)` blocks to ternary form:

- **`gen_shared_imm_regs`**: Each signal has a single `if` condition; converted to
  `cond ? val : signal` (explicit recirculation). Comment about zero-extension retained.
- **`gen_separate_imm_regs`**: Signals in both `if (i_wb_en)` and `if (i_cnt_en)` blocks;
  since `i_cnt_en` block comes last (non-blocking "last wins"), ternary order is
  `i_cnt_en ? ... : i_wb_en ? ... : signal`.
- **`gen_immdec_w_eq_4`**: Same i_cnt_en-first ternary pattern for all 27 shift register bits.

No case statements in this module. FEV passed all 3 configs.

## Eliminate Always Comb

No `always_comb` or non-edge-triggered `always` blocks in this module. All `always` blocks are `always @(posedge clk)`. Task requires no changes.

## Procedural For Loops

No procedural `for` loops in this module. Task requires no changes.

## Issues / Concerns

- No reset: FEV relies entirely on signal matching for state initialization.
  If signal names diverge significantly, FEV may become unsound.
- `i_wb_en | i_cnt_en`: The combined enable creates overlapping conditions
  in the W==1 shared-regs branch (both `i_wb_en` and `i_cnt_en` can be
  simultaneously true). The `i_wb_en` assignment takes priority inside the
  conditional structure. This must be preserved exactly in conversion.
