#!/usr/bin/env python3
"""Replace tabs with spaces in wip.tlv (4-space tab stops)."""
import sys
import re

filename = sys.argv[1] if len(sys.argv) > 1 else "wip.tlv"
with open(filename, "r") as f:
    content = f.read()
new_content = content.expandtabs(4)
if new_content != content:
    with open(filename, "w") as f:
        f.write(new_content)
    print(f"Replaced tabs with spaces in {filename}")
else:
    print(f"No tabs found in {filename}")
