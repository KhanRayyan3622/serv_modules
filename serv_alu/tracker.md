# Conversion Tracker: serv_alu

## FEV Status

All FEV runs **PASS**. Two configurations exercised:

| Config | EQY file | Params | Partitions proved |
|--------|----------|--------|------------------|
| W=1 (default) | `fev_full.eqy` | default | 13 of 13 |
| W=2 | `fev_full_W_2.eqy` | `chparam -set W 2` | 13 of 13 |

FEV methodology is sound: SAT-based equivalence with depth 10, covering both
branches of the `if (W > 1)` M5 condition. Match entries cover all 11 internal
signals plus the 2 module outputs.

**Match list caveat:** Gate-model signal names use SandPiper's `DEFAULT_*_a0`
convention (e.g., `gold-match cmp_r DEFAULT_cmp_r_a0`). These names are tied to
SandPiper 1.14-2022/10/10-beta-Pro. A SandPiper upgrade may change the generated
names and require updating the `[match serv_alu]` sections in both `.eqy` files.

---

## Concerns and Deviations

### Reconstructed helper scripts
The `desktop_agent_verilog_conversion/` toolkit was absent from this environment.
`scripts/fev.sh`, `scripts/no_tabs.py`, `scripts/rename_sigs.py`, and
`scripts/get_task.py` were reconstructed from the task descriptions. They are
functional stubs that should be reviewed against the originals if available.

### Functional clock enable on `cmp_r`
The original design gates `cmp_r` registration on `i_en` (`if (i_en) cmp_r <= o_cmp`).
This is a **functional** enable — the value of `cmp_r` when `i_en` is low is
architecturally significant (used in `result_eq` and `result_slt`). The conversion
preserves this exactly via `<<1$cmp_r = $en ? $cmp : $cmp_r;`. It was NOT treated
as a DONT-CARE. Any future optimization using `?$en` when conditions must account
for this dependency.

### No reset input — uninitialized state
`cmp_r` and `add_cy_r` have no reset and are uninitialized at power-on. FEV is
sound because EQY uses induction with matching initial state names. However, in
any simulation or formal flow that does not use matching initial states, the
design's behavior before state settles is undefined. Adding reset would improve
robustness but requires a non-FEV-able functional change.

### Upper bits of `add_cy_r` always zero
`add_cy_r` is declared `[B:0]` but bits `[B:1]` are always 0 (the register is
assigned a 1-bit value zero-extended to W bits). The conversion preserves this
faithfully. Simplifying `add_cy_r` to a scalar and adjusting references would
be a clean-up opportunity but requires a renaming change not verifiable by FEV
without additional infrastructure.

### M5 configuration coverage
Only W=1 and W=2 are FEV-tested. W=3, W=4, … elaborate identically to W=2 (the
same M5 branch fires for all W>1). The two configurations are sufficient to cover
all elaboration paths, but if the module is ever used with very large W, the
arithmetic expressions (e.g., `{W{$sub}}`, `{B{1'b0}}`) should be re-examined
for correctness at large widths.

---

## Code Size Assessment

| Artifact | Lines |
|----------|-------|
| `prepared.sv` (original module body) | 82 |
| `wip.tlv` (full file incl. M5 header, macro, module shell) | ~100 |
| `\TLV serv_alu` macro body alone | ~45 |

The TLV macro body is ~20% smaller than the original module body. Reduction
comes from: no separate signal declarations; single non-blocking assignment per
state register (no multi-assignment always block); no `generate`/`endgenerate`
boilerplate. The full file is slightly larger due to the M5 version header and
the explicit input/output connection sections.

---

## Suggested Further Optimizations

These were not implemented because they would introduce functional changes not
verifiable by the current EQY-only FEV setup:

1. **`?$en` when condition on `$cmp_r`**: The `$cmp_r` register updates only
   when `$en` is asserted. In TLV style this could be expressed as a `?$en`
   scope, but because `$cmp_r` is read when `$en` is deasserted (for `result_slt`
   and `result_eq`), this is a functional gate, not a DONT-CARE gate. Introducing
   `?$en` here would require swapping gold/gate roles in EQY to treat the gated
   value as authoritative.

2. **Pipeline stages**: Currently all logic sits in `@0`. If the design were
   ever pipelined (e.g., separating the adder stage from the comparator), the
   TLV structure would accommodate this naturally. No restructuring was done as
   it would change timing.
