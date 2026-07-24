#!/usr/bin/env python3
"""
rename_sigs.py — signal naming helper for TLV conversion.

Usage:
  rename_sigs.py -n -a           Report all non-compliant names in fev_full.eqy
  rename_sigs.py -t name1 ...    Test if names comply with TLV naming rules
  rename_sigs.py old new         Apply rename old→new in wip.tlv and fev_full.eqy
  rename_sigs.py -h              Show this help
"""
import re, os, sys

WORKDIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WIP      = os.path.join(WORKDIR, "wip.tlv")
FEV_FULL = os.path.join(WORKDIR, "fev_full.eqy")

# TLV pipesignal naming rules:
#   - lowercase ASCII letters, digits, underscores only
#   - tokens (split by '_') must be: one+ letters, then zero+ digits
#   - first two characters must be letters
TOKEN_RE = re.compile(r'^[a-z][a-z0-9]*$')

def tokens(name):
    return name.split('_')

def is_compliant(name):
    if not name:
        return False
    if not (name[0].isalpha() and len(name) > 1 and name[1].isalpha()):
        return False
    if not re.fullmatch(r'[a-z0-9_]+', name):
        return False
    for tok in tokens(name):
        if not tok:
            return False  # double underscore
        if not re.fullmatch(r'[a-z]+[0-9]*', tok):
            return False
    return True

def parse_match_section(text):
    """Return list of (gold_name, gate_name) from [match ...] section."""
    pairs = []
    in_match = False
    for line in text.splitlines():
        stripped = line.strip()
        if re.match(r'\[match\b', stripped):
            in_match = True
            continue
        if stripped.startswith('[') and in_match:
            in_match = False
        if in_match and stripped.startswith('gold-match'):
            parts = stripped.split()
            if len(parts) >= 3:
                pairs.append((parts[1], parts[2]))
    return pairs

def report_non_compliant():
    with open(FEV_FULL) as f:
        text = f.read()
    pairs = parse_match_section(text)
    issues = []
    for gold, gate in pairs:
        for name in (gold, gate):
            # Strip scope prefix for TLV names (e.g. |default/ii[*]<>0$foo → foo)
            bare = re.sub(r'.*\$', '', name)
            bare = re.sub(r'\[.*', '', bare)
            if bare and not is_compliant(bare):
                issues.append((name, bare))
    if issues:
        print("Non-compliant signal names in fev_full.eqy:")
        for orig, bare in issues:
            print(f"  {orig!r}  (bare: {bare!r})")
    else:
        print("All signal names in fev_full.eqy are TLV-compliant.")
    return issues

def test_names(names):
    all_ok = True
    for name in names:
        ok = is_compliant(name)
        status = "OK" if ok else "NON-COMPLIANT"
        print(f"  {name!r}: {status}")
        if not ok:
            all_ok = False
    return all_ok

def apply_rename(old, new):
    # Rename in wip.tlv
    with open(WIP) as f:
        wip = f.read()
    wip2 = re.sub(r'\b' + re.escape(old) + r'\b', new, wip)
    changed_wip = wip2 != wip
    if changed_wip:
        with open(WIP, 'w') as f:
            f.write(wip2)
        print(f"wip.tlv: renamed {old!r} → {new!r}")
    else:
        print(f"wip.tlv: {old!r} not found")

    # Rename in fev_full.eqy
    with open(FEV_FULL) as f:
        fev = f.read()
    fev2 = re.sub(r'\b' + re.escape(old) + r'\b', new, fev)
    changed_fev = fev2 != fev
    if changed_fev:
        with open(FEV_FULL, 'w') as f:
            f.write(fev2)
        print(f"fev_full.eqy: renamed {old!r} → {new!r}")
    else:
        print(f"fev_full.eqy: {old!r} not found")

def main():
    args = sys.argv[1:]
    if not args or '-h' in args:
        print(__doc__)
        return
    if '-t' in args:
        idx = args.index('-t')
        names = args[idx+1:]
        test_names(names)
        return
    if '-n' in args and '-a' in args:
        report_non_compliant()
        return
    if len(args) == 2 and not args[0].startswith('-'):
        apply_rename(args[0], args[1])
        return
    print(__doc__)

if __name__ == '__main__':
    main()
