#!/usr/bin/env python3
"""
rename_sigs.py - Signal naming compliance checker and renamer.
Usage:
  rename_sigs.py -n -a              # report non-compliant names from fev_full.eqy
  rename_sigs.py -t name1 name2     # test names for compliance
  rename_sigs.py old new            # rename signal in wip.tlv and fev_full.eqy
  rename_sigs.py -h                 # help
"""
import sys, re, os

proj_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

TOKEN_RE = re.compile(r'^[a-z][a-z0-9]*(_[a-z][a-z0-9]*)*$')

def is_compliant(name):
    """Check TLV pipesignal naming: lowercase, tokens sep by _, each token: letters+digits, first 2 chars letters."""
    if len(name) < 2 or not name[0].isalpha() or not name[1].isalpha():
        return False, "first two chars must be letters"
    tokens = name.split('_')
    for tok in tokens:
        if not tok:
            return False, "empty token (double underscore?)"
        if not tok[0].isalpha():
            return False, f"token '{tok}' must start with a letter"
        if not re.match(r'^[a-z][a-z0-9]*$', tok):
            return False, f"token '{tok}' has non-lowercase-alnum chars"
    return True, "ok"

def check_name(name):
    ok, reason = is_compliant(name)
    return ok, reason

args = sys.argv[1:]

if not args or '-h' in args:
    print(__doc__)
    sys.exit(0)

if '-t' in args:
    idx = args.index('-t')
    names = args[idx+1:]
    for n in names:
        ok, reason = check_name(n)
        print(f"  {n}: {'OK' if ok else 'NON-COMPLIANT - ' + reason}")
    sys.exit(0)

if '-n' in args and '-a' in args:
    eqy = os.path.join(proj_dir, "fev_full.eqy")
    if not os.path.exists(eqy):
        print("fev_full.eqy not found")
        sys.exit(1)
    with open(eqy) as f:
        lines = f.readlines()
    issues = []
    for line in lines:
        m = re.match(r'\s*gold-match\s+(\S+)\s+(\S+)', line)
        if m:
            gold, gate = m.group(1), m.group(2)
            for sig in [gold, gate]:
                # Strip array indices for checking
                base = re.sub(r'\[.*\]', '', sig)
                ok, reason = check_name(base)
                if not ok:
                    issues.append(f"  {sig}: {reason}")
    if issues:
        print("Non-compliant signal names:")
        for i in issues:
            print(i)
    else:
        print("All signal names are compliant.")
    sys.exit(0)

if len(args) == 2 and not args[0].startswith('-'):
    old, new = args[0], args[1]
    for fname in ['wip.tlv', 'fev_full.eqy', 'fev.eqy']:
        fpath = os.path.join(proj_dir, fname)
        if os.path.exists(fpath):
            with open(fpath) as f:
                content = f.read()
            new_content = re.sub(r'\b' + re.escape(old) + r'\b', new, content)
            if new_content != content:
                with open(fpath, 'w') as f:
                    f.write(new_content)
                print(f"  Updated {fname}")
    sys.exit(0)

print("Unknown arguments. Run with -h for help.")
sys.exit(1)
