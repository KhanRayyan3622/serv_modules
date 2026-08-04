#!/usr/bin/env python3
"""Replace tabs with spaces in wip.tlv (4 spaces per tab)."""
import sys
import os

proj_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
wip = os.path.join(proj_dir, "wip.tlv")

with open(wip, "r") as f:
    content = f.read()

new_content = content.expandtabs(4)

if new_content == content:
    print("no_tabs.py: No tabs found.")
else:
    with open(wip, "w") as f:
        f.write(new_content)
    n = content.count("\t")
    print(f"no_tabs.py: Replaced {n} tab(s) with spaces.")
