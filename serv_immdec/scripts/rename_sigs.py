#!/usr/bin/env python3
"""Helper to check and rename signals for TLV naming compliance.

Usage:
  rename_sigs.py -n -a            # dry-run: show all match entries and violations
  rename_sigs.py -t name1 name2   # test whether names are TLV-compliant
  rename_sigs.py old_name new_name # apply rename in wip.tlv and fev_full.eqy
"""
import sys
import os
import re
import argparse

script_dir = os.path.dirname(os.path.abspath(__file__))
proj_dir = os.path.dirname(script_dir)


def check_name(name):
    """Return (ok, reason). Checks TLV pipesignal naming rules."""
    # Ignore leading $ for pipesignals
    base = name.lstrip('$')
    # Strip array/scope suffixes like [*], [3:0]
    base = re.sub(r'\[.*?\]', '', base)
    # Strip scope prefix (like gen_foo.)
    base_parts = base.split('.')
    base = base_parts[-1]

    if not base:
        return True, ""  # Empty after stripping; skip

    # Rule 1: lowercase word chars only
    if not re.match(r'^[a-z0-9_]+$', base):
        return False, f"Non-lowercase or non-word chars in '{base}'"
    # Rule 2: tokens (split by _) must be [a-z]+[0-9]*
    tokens = [t for t in base.split('_') if t]
    for token in tokens:
        if not re.match(r'^[a-z]+[0-9]*$', token):
            return False, f"Token '{token}' in '{base}' must be letters then digits"
    # Rule 3: first two chars must be letters
    letters = re.sub(r'[^a-z]', '', base)
    if len(letters) < 2 or not re.match(r'^[a-z]{2}', base):
        return False, f"Name '{base}' must start with at least two letters"
    return True, ""


def main():
    parser = argparse.ArgumentParser(description='Signal rename helper for TLV conversion')
    parser.add_argument('-n', '--dry-run', action='store_true')
    parser.add_argument('-a', '--all', action='store_true', help='Show all, not just violations')
    parser.add_argument('-t', '--test', nargs='+', metavar='NAME', help='Test names for compliance')
    parser.add_argument('-h2', '--help2', action='store_true', help='Extended help')
    parser.add_argument('names', nargs='*', help='old_name new_name for rename, or single name with -t')
    args = parser.parse_args()

    if args.test:
        for name in args.test:
            ok, msg = check_name(name)
            status = "OK" if ok else "FAIL"
            detail = "" if ok else f": {msg}"
            print(f"{status}: {name}{detail}")
        return

    eqy_path = os.path.join(proj_dir, 'fev_full.eqy')
    wip_path = os.path.join(proj_dir, 'wip.tlv')

    if args.dry_run or args.all:
        if not os.path.exists(eqy_path):
            print(f"Not found: {eqy_path}")
            return
        with open(eqy_path) as f:
            lines = f.readlines()
        violations = 0
        for line in lines:
            m = re.match(r'\s*gold-match\s+(\S+)\s+(\S+)', line)
            if m:
                gold_name, gate_name = m.group(1), m.group(2)
                ok, msg = check_name(gate_name)
                if not ok:
                    print(f"VIOLATION: {gate_name}  ({msg})")
                    violations += 1
                elif args.all:
                    print(f"ok: gold={gold_name}  gate={gate_name}")
        if violations == 0:
            print("No naming violations found.")
        else:
            print(f"{violations} violation(s) found.")
        return

    if len(args.names) == 2:
        old_name, new_name = args.names
        ok, msg = check_name(new_name)
        if not ok:
            print(f"WARNING: new name '{new_name}' is not TLV-compliant: {msg}")

        changed = False
        for path in [wip_path, eqy_path]:
            if not os.path.exists(path):
                continue
            with open(path) as f:
                content = f.read()
            new_content = re.sub(r'\b' + re.escape(old_name) + r'\b', new_name, content)
            if new_content != content:
                with open(path, 'w') as f:
                    f.write(new_content)
                print(f"Renamed '{old_name}' -> '{new_name}' in {os.path.basename(path)}")
                changed = True
        if not changed:
            print(f"No occurrences of '{old_name}' found.")
        return

    parser.print_help()


if __name__ == '__main__':
    main()
