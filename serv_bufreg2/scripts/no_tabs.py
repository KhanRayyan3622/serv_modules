#!/usr/bin/env python3
"""Replace tabs with spaces in wip.tlv (3 spaces per tab, per TLV convention)."""
import os, sys

WORKDIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WIP = os.path.join(WORKDIR, "wip.tlv")

with open(WIP, "r") as f:
    src = f.read()

dst = src.replace("\t", "   ")

if dst == src:
    print("no_tabs.py: no tabs found in wip.tlv")
else:
    count = src.count("\t")
    with open(WIP, "w") as f:
        f.write(dst)
    print(f"no_tabs.py: replaced {count} tab(s) with spaces in wip.tlv")
