#!/bin/bash
# FEV script: compile wip.tlv to wip.sv, run EQY checks, and checkpoint.
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJ_DIR="$(dirname "$SCRIPT_DIR")"
cd "$PROJ_DIR"

# --- Step 1: Produce wip.sv ---
if grep -q '\\m5_TLV_version' wip.tlv 2>/dev/null; then
    echo "=== Compiling TLV with sandpiper-saas ==="
    # If config.json has M5_configs, compile for each config
    if python3 -c "import json,sys; d=json.load(open('config.json')); sys.exit(0 if 'M5_configs' in d else 1)" 2>/dev/null; then
        DEFAULT_CFG=$(python3 -c "import json; d=json.load(open('config.json')); print(d.get('default_config',''))")
        python3 -c "
import json,subprocess,os,sys
d = json.load(open('config.json'))
cfgs = d.get('M5_configs', {})
default_cfg = d.get('default_config', '')
for name, flags in cfgs.items():
    out = 'wip_{}.sv'.format(name)
    cmd = ['sandpiper-saas', '-i', 'wip.tlv', '-o', out] + flags.split()
    print('Compiling', out)
    subprocess.run(cmd, check=True)
# Symlink default config to wip.sv
if default_cfg and os.path.exists('wip_{}.sv'.format(default_cfg)):
    if os.path.lexists('wip.sv'):
        os.remove('wip.sv')
    os.symlink('wip_{}.sv'.format(default_cfg), 'wip.sv')
elif cfgs:
    first = list(cfgs.keys())[0]
    if os.path.lexists('wip.sv'):
        os.remove('wip.sv')
    os.symlink('wip_{}.sv'.format(first), 'wip.sv')
"
    else
        sandpiper-saas -i wip.tlv -o wip.sv
    fi
else
    echo "=== wip.tlv is Verilog — copying to wip.sv ==="
    cp wip.tlv wip.sv
fi

# --- Step 2: Run EQY ---
PASS=true
FAIL_LIST=()
mkdir -p eqy_work

for eqy_file in fev_full.eqy fev_full_*.eqy; do
    [ -f "$eqy_file" ] || continue
    jobname="${eqy_file%.eqy}"
    echo ""
    echo "=== Running $eqy_file ==="
    if eqy --force -d "eqy_work/${jobname}" "$eqy_file"; then
        echo "PASS: $eqy_file"
    else
        echo "FAIL: $eqy_file"
        PASS=false
        FAIL_LIST+=("$eqy_file")
    fi
done

# --- Step 3: Checkpoint ---
NNN=$(printf "%03d" "$(find history -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)")
mkdir -p "history/$NNN"
cp wip.tlv "history/$NNN/wip.tlv"
[ -f status.json ] && cp status.json "history/$NNN/status.json"

echo ""
if $PASS; then
    echo "=== ALL FEV CHECKS PASSED. Checkpoint: history/$NNN/ ==="
    exit 0
else
    echo "=== FEV FAILED: ${FAIL_LIST[*]} ==="
    echo "Checkpoint saved to history/$NNN/ regardless."
    exit 1
fi
