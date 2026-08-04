#!/usr/bin/env python3
"""Replace tabs with spaces in wip.tlv (3 spaces per tab for TLV style)."""
import os

script_dir = os.path.dirname(os.path.abspath(__file__))
proj_dir = os.path.dirname(script_dir)
wip_path = os.path.join(proj_dir, 'wip.tlv')

with open(wip_path, 'r') as f:
    content = f.read()

new_content = content.expandtabs(3)

if new_content != content:
    with open(wip_path, 'w') as f:
        f.write(new_content)
    print(f"Replaced tabs with spaces in {wip_path}")
else:
    print("No tabs found.")
