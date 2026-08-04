#!/usr/bin/env bash
# fev.sh — Run formal equivalence verification between feved.tlv (gold) and wip.tlv (gate).
# Reconstructed from task descriptions because desktop_agent_verilog_conversion/ was absent.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJ_DIR="$(dirname "$SCRIPT_DIR")"
cd "$PROJ_DIR"

echo "=== FEV: $(date) ==="

# ── Step 1: produce wip.sv (and wip_<CONFIG>.sv) from wip.tlv ────────────────
FIRST_LINE="$(head -1 wip.tlv)"
if [[ "$FIRST_LINE" == '\m5_TLV_version'* ]] || [[ "$FIRST_LINE" == '\TLV_version'* ]]; then
    # Read M5 configs from config.json if present
    M5_CONFIGS=()
    DEFAULT_CONFIG=""
    if [ -f config.json ] && command -v python3 &>/dev/null; then
        while IFS= read -r line; do M5_CONFIGS+=("$line"); done < \
            <(python3 -c "
import json, sys
cfg = json.load(open('config.json'))
cfgs = cfg.get('M5_configs', {})
dflt = cfg.get('default_config', '')
for name, args in cfgs.items():
    print(name + '|' + args)
print('__default__' + '|' + dflt)
" 2>/dev/null)
        for entry in "${M5_CONFIGS[@]}"; do
            if [[ "$entry" == __default__* ]]; then
                DEFAULT_CONFIG="${entry#__default__|}"
            fi
        done
    fi

    if [ ${#M5_CONFIGS[@]} -le 1 ]; then
        # No M5 configs — single SandPiper run
        echo "Compiling wip.tlv via SandPiper..."
        sandpiper-saas -i wip.tlv -o wip.sv 2>&1 | tee sandpiper.log
        if [ "${PIPESTATUS[0]}" -ne 0 ]; then
            echo "ERROR: SandPiper compilation failed — see sandpiper.log"; exit 1
        fi
        echo "SandPiper OK"
    else
        # Run SandPiper for each M5 config
        for entry in "${M5_CONFIGS[@]}"; do
            [[ "$entry" == __default__* ]] && continue
            CONFIG_NAME="${entry%%|*}"
            M5_ARGS="${entry#*|}"
            OUT_SV="wip_${CONFIG_NAME}.sv"
            echo "Compiling wip.tlv [${CONFIG_NAME}] via SandPiper..."
            # shellcheck disable=SC2086
            sandpiper-saas -i wip.tlv -o "$OUT_SV" $M5_ARGS 2>&1 | tee "sandpiper_${CONFIG_NAME}.log"
            if [ "${PIPESTATUS[0]}" -ne 0 ]; then
                echo "ERROR: SandPiper failed for config ${CONFIG_NAME}"; exit 1
            fi
            echo "SandPiper OK [${CONFIG_NAME}]"
        done
        # Link wip.sv -> default config output
        if [ -n "$DEFAULT_CONFIG" ] && [ -f "wip_${DEFAULT_CONFIG}.sv" ]; then
            ln -sf "wip_${DEFAULT_CONFIG}.sv" wip.sv
            echo "Linked wip.sv -> wip_${DEFAULT_CONFIG}.sv"
        fi
    fi
else
    echo "wip.tlv is plain SV; copying to wip.sv"
    cp wip.tlv wip.sv
fi

# ── Step 2: run EQY for every fev_full*.eqy ──────────────────────────────────
OVERALL=0
shopt -s nullglob
EQY_FILES=(fev_full*.eqy)
shopt -u nullglob

if [ ${#EQY_FILES[@]} -eq 0 ]; then
    echo "ERROR: no fev_full*.eqy files found"; exit 1
fi

for EQY_FILE in "${EQY_FILES[@]}"; do
    WORKDIR="${EQY_FILE%.eqy}"
    echo ""
    echo "--- EQY: $EQY_FILE (workdir: $WORKDIR) ---"
    eqy -f "$EQY_FILE" -d "$WORKDIR" 2>&1 | tee "${WORKDIR}.log"
    EQY_RC="${PIPESTATUS[0]}"
    if [ "$EQY_RC" -ne 0 ]; then
        echo "RESULT: FAIL — $EQY_FILE"; OVERALL=1
    else
        echo "RESULT: PASS — $EQY_FILE"
    fi
done

echo ""
if [ "$OVERALL" -eq 0 ]; then echo "=== ALL FEV CHECKS PASSED ==="; else echo "=== ONE OR MORE FEV CHECKS FAILED ==="; fi
exit "$OVERALL"
