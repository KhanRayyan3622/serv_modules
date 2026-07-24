#!/usr/bin/env bash
# fev.sh — Formal Equivalence Verification runner for Verilog-to-TLV conversion
# Compares wip.tlv (gate) against feved.tlv (gold).
# On PASS: updates feved.tlv and creates a history checkpoint.
# On FAIL: exits non-zero; feved.tlv is unchanged.

set -euo pipefail

WORKDIR="$(cd "$(dirname "$0")/.." && pwd)"
MODULE="serv_bufreg2"

# ── Detect TLV format independently for wip and feved ─────────────────────────
is_tlv() { head -1 "$1" | grep -qF '\m5_TLV_version'; }

cd "$WORKDIR"

if is_tlv wip.tlv; then
    if [ -f "$WORKDIR/config.json" ]; then
        echo "=== TLV mode with M5 configs: compiling per config ==="
        python3 - "$WORKDIR" << 'PYEOF'
import json, subprocess, os, sys, shutil
workdir = sys.argv[1]
os.chdir(workdir)
cfg = json.load(open("config.json"))
default = cfg.get("default_config", "")
for name, args_str in cfg.get("M5_configs", {}).items():
    out = f"wip_{name}.sv"
    m5args = args_str.split()
    cmd = ["sandpiper-saas", "-i", "wip.tlv", "-o", out, "--outdir", "."] + m5args
    print(f"  Compiling {out} ...", flush=True)
    r = subprocess.run(cmd, capture_output=True)
    if r.returncode != 0:
        print(r.stderr.decode(), file=sys.stderr)
        sys.exit(1)
if default:
    shutil.copy(f"wip_{default}.sv", "wip.sv")
    print(f"  Created wip.sv (= wip_{default}.sv)", flush=True)
PYEOF
    else
        echo "=== TLV mode: compiling wip.tlv ==="
        sandpiper-saas -i wip.tlv -o wip.sv --outdir .
    fi
    GATE="$WORKDIR/wip.sv"
else
    echo "=== Verilog mode for wip: using wip.tlv directly ==="
    GATE="$WORKDIR/wip.tlv"
fi

if is_tlv feved.tlv; then
    if [ -f "$WORKDIR/config.json" ]; then
        echo "=== TLV mode with M5 configs: compiling feved per config ==="
        python3 - "$WORKDIR" << 'PYEOF'
import json, subprocess, os, sys, shutil
workdir = sys.argv[1]
os.chdir(workdir)
cfg = json.load(open("config.json"))
default = cfg.get("default_config", "")
for name, args_str in cfg.get("M5_configs", {}).items():
    out = f"feved_{name}.sv"
    m5args = args_str.split()
    cmd = ["sandpiper-saas", "-i", "feved.tlv", "-o", out, "--outdir", "."] + m5args
    print(f"  Compiling {out} ...", flush=True)
    r = subprocess.run(cmd, capture_output=True)
    if r.returncode != 0:
        print(r.stderr.decode(), file=sys.stderr)
        sys.exit(1)
if default:
    shutil.copy(f"feved_{default}.sv", "feved.sv")
    print(f"  Created feved.sv (= feved_{default}.sv)", flush=True)
PYEOF
    else
        echo "=== TLV mode: compiling feved.tlv ==="
        sandpiper-saas -i feved.tlv -o feved.sv --outdir .
    fi
    GOLD="$WORKDIR/feved.sv"
else
    echo "=== Verilog mode for feved: using feved.tlv directly ==="
    GOLD="$WORKDIR/feved.tlv"
fi

# ── Temp workspace ─────────────────────────────────────────────────────────────
RUN_TMP="$(mktemp -d)"
trap 'rm -rf "$RUN_TMP"' EXIT

PASS=1

# ── run_eqy helper ─────────────────────────────────────────────────────────────
run_eqy() {
    local src="$1"
    local name
    name="$(basename "$src" .eqy)"
    local dst="$RUN_TMP/$name.eqy"
    local wdir="$RUN_TMP/$name"

    # Substitute placeholder paths with real absolute paths.
    # fev*.eqy templates use feved.tlv / wip.tlv as default placeholders;
    # fev_full_<config>.eqy files use wip_<config>.sv for config-specific gates.
    local sed_cmd
    sed_cmd=(sed -e "s|feved\.tlv|$GOLD|g" -e "s|wip\.tlv|$GATE|g")
    if [ -f "$WORKDIR/config.json" ]; then
        while IFS= read -r rule; do
            [ -n "$rule" ] && sed_cmd+=(-e "$rule")
        done < <(python3 -c "
import json, os
cfg = json.load(open('$WORKDIR/config.json'))
for n in cfg.get('M5_configs', {}):
    wf = '$WORKDIR/wip_' + n + '.sv'
    ff = '$WORKDIR/feved_' + n + '.sv'
    print(f's|wip_{n}\\.sv|{wf}|g')
    print(f's|feved_{n}\\.sv|{ff}|g')
" 2>/dev/null)
    fi
    "${sed_cmd[@]}" "$src" > "$dst"

    echo ""
    echo "── Running EQY: $name ──"
    if eqy -d "$wdir" "$dst" 2>&1; then
        echo "── PASS: $name ──"
        return 0
    else
        echo "── FAIL: $name ──"
        PASS=0
        return 1
    fi
}

# ── Run all EQY configs ────────────────────────────────────────────────────────
[ -f "$WORKDIR/fev.eqy" ]      && run_eqy "$WORKDIR/fev.eqy"
[ -f "$WORKDIR/fev_full.eqy" ] && run_eqy "$WORKDIR/fev_full.eqy"

for f in "$WORKDIR"/fev_full_*.eqy; do
    [ -f "$f" ] && run_eqy "$f"
done

# ── Report ─────────────────────────────────────────────────────────────────────
echo ""
if [ "$PASS" -eq 1 ]; then
    echo "═══════════════════════════════"
    echo "         FEV PASS"
    echo "═══════════════════════════════"

    # Update feved.tlv
    cp "$WORKDIR/wip.tlv" "$WORKDIR/feved.tlv"

    # ── History checkpoint ─────────────────────────────────────────────────────
    HIST="$WORKDIR/history"
    mkdir -p "$HIST"

    LAST="$(ls "$HIST" 2>/dev/null | grep -E '^[0-9]+$' | sort -n | tail -1 || true)"
    if [ -z "$LAST" ]; then N=0; else N=$(( 10#$LAST + 1 )); fi
    NNN="$(printf '%03d' "$N")"

    mkdir -p "$HIST/$NNN"
    cp "$WORKDIR/wip.tlv" "$HIST/$NNN/"

    # Read task name / llm note from status.json
    TASK="unknown"
    LLM_NOTE=""
    if [ -f "$WORKDIR/status.json" ]; then
        TASK="$(python3 -c "
import json, sys
try:
    d = json.load(open('$WORKDIR/status.json'))
    print(d.get('task','unknown'))
except Exception as e:
    print('unknown')
" 2>/dev/null || echo 'unknown')"
        LLM_NOTE="$(python3 -c "
import json
try:
    d = json.load(open('$WORKDIR/status.json'))
    print(d.get('llm',''))
except Exception:
    print('')
" 2>/dev/null || echo '')"
    fi

    python3 - <<PYEOF
import json
d = {"task": "$TASK", "fev.sh": "pass", "llm": "$LLM_NOTE"}
with open("$HIST/$NNN/status.json", "w") as f:
    json.dump(d, f, indent=2)
PYEOF

    echo "Checkpoint saved → history/$NNN/"
    exit 0
else
    echo "═══════════════════════════════"
    echo "         FEV FAIL"
    echo "═══════════════════════════════"
    exit 1
fi
