#!/usr/bin/env python3
"""
rename_sigs.py — stub matching the interface described in conversion_tasks.md.

Usage:
  rename_sigs.py -n -a           Report non-compliant names in fev_full.eqy
  rename_sigs.py -t name1 ...    Test names for TLV compliance
  rename_sigs.py old new         Rename signal old→new in wip.tlv + fev_full.eqy
  rename_sigs.py -h              Show this help
"""
import sys, re, os

TOKEN_RE = re.compile(r'^[a-z][a-z]([a-z0-9]*(_[a-z][a-z0-9]*)*)?$')

def is_compliant(name):
    if name in ('clk',):
        return True
    return bool(TOKEN_RE.match(name))

def report_noncompliant():
    if not os.path.exists('fev_full.eqy'):
        print("fev_full.eqy not found"); return
    with open('fev_full.eqy') as f:
        for i, line in enumerate(f, 1):
            m = re.match(r'\s*gold-match\s+(\S+)\s+(\S+)', line)
            if m:
                gate_name = m.group(2)
                # Strip array indexing for check
                base = re.sub(r'\[.*', '', gate_name)
                if not is_compliant(base):
                    print(f"  Line {i}: non-compliant gate name: {gate_name}")

def test_names(names):
    for n in names:
        status = "OK" if is_compliant(n) else "FAIL"
        print(f"  {n}: {status}")

def rename(old, new, files=('wip.tlv', 'fev_full.eqy')):
    for fn in files:
        if not os.path.exists(fn):
            continue
        with open(fn) as f:
            content = f.read()
        new_content = re.sub(r'\b' + re.escape(old) + r'\b', new, content)
        if new_content != content:
            with open(fn, 'w') as f:
                f.write(new_content)
            print(f"  Renamed '{old}' → '{new}' in {fn}")
        else:
            print(f"  '{old}' not found in {fn}")

if __name__ == '__main__':
    args = sys.argv[1:]
    if not args or '-h' in args:
        print(__doc__); sys.exit(0)
    if '-n' in args or '-a' in args:
        report_noncompliant()
    elif '-t' in args:
        idx = args.index('-t')
        test_names(args[idx+1:])
    elif len(args) == 2:
        rename(args[0], args[1])
    else:
        print(__doc__); sys.exit(1)
