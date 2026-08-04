#!/bin/bash
# fev.sh - Formal Equivalence Verification for wip.tlv vs prepared.sv
# Usage: cd <proj_dir> && ./scripts/fev.sh
# Returns: 0 on PASS, 1 on FAIL

PROJ_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJ_DIR"

WIP_TLV="wip.tlv"

# Determine if wip.tlv is a TLV file or raw Verilog
if head -1 "$WIP_TLV" | grep -q '\\m5_TLV_version'; then
    echo "[fev.sh] wip.tlv is TLV format."
    if [ -f config.json ]; then
        echo "[fev.sh] Found config.json — running sandpiper for each M5 config..."
        DEFAULT_CONFIG=$(python3 -c "import json; d=json.load(open('config.json')); print(d.get('default_config',''))")
        python3 -c "
import json, subprocess, sys, os
d = json.load(open('config.json'))
configs = d.get('M5_configs', {})
default_cfg = d.get('default_config', '')
for name, m5args in configs.items():
    out_sv = f'wip_{name}.sv'
    cmd = f'sandpiper-saas -i wip.tlv -o {out_sv} --outdir . {m5args}'
    print(f'[fev.sh]   sandpiper: {name} ({m5args})')
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True)
    has_fatal = 'FATAL_ERROR' in r.stdout or 'FATAL_ERROR' in r.stderr
    if has_fatal or r.returncode > 1:
        print(f'[fev.sh] FAIL: sandpiper for config {name}')
        print(r.stdout); print(r.stderr)
        sys.exit(1)
    if r.returncode == 1:
        print(f'[fev.sh]   sandpiper warnings (non-fatal) for {name}')
        for line in r.stderr.splitlines():
            if 'WARNING' in line or 'ERROR' in line:
                print(f'[fev.sh]     {line}')
    print(f'[fev.sh]   -> {out_sv}')
"
        if [ $? -ne 0 ]; then
            echo "[fev.sh] RESULT: FAIL (sandpiper)"
            exit 1
        fi
        # Symlink wip.sv -> wip_<default>.sv
        DEFAULT_SV="wip_${DEFAULT_CONFIG}.sv"
        if [ -f "$DEFAULT_SV" ]; then
            ln -sf "$DEFAULT_SV" wip.sv
            echo "[fev.sh] Linked wip.sv -> $DEFAULT_SV"
        else
            echo "[fev.sh] FAIL: default config output $DEFAULT_SV not found"
            exit 1
        fi
    else
        echo "[fev.sh] No config.json — running sandpiper (single config)..."
        sandpiper-saas -i wip.tlv -o wip.sv --outdir .
        if [ $? -ne 0 ]; then
            echo "[fev.sh] RESULT: FAIL (sandpiper)"
            exit 1
        fi
    fi
else
    echo "[fev.sh] wip.tlv is Verilog (pre-TLV), copying to wip.sv"
    cp "$WIP_TLV" wip.sv
fi

OVERALL=0

# Run basic FEV
echo "[fev.sh] Running eqy (fev.eqy)..."
eqy -f fev.eqy
if [ $? -ne 0 ]; then
    echo "[fev.sh] FAIL: fev.eqy"
    OVERALL=1
fi

# Run full FEV configs
for eqy_file in fev_full*.eqy; do
    if [ -f "$eqy_file" ]; then
        echo "[fev.sh] Running eqy ($eqy_file)..."
        eqy -f "$eqy_file"
        if [ $? -ne 0 ]; then
            echo "[fev.sh] FAIL: $eqy_file"
            OVERALL=1
        fi
    fi
done

if [ $OVERALL -ne 0 ]; then
    echo "[fev.sh] RESULT: FAIL"
    exit 1
fi

echo "[fev.sh] RESULT: PASS"
cp "$WIP_TLV" feved.tlv
exit 0
