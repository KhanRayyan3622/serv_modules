#!/usr/bin/env python3
"""Navigate tasks in conversion_tasks.md."""
import sys
import os
import re
import json

script_dir = os.path.dirname(os.path.abspath(__file__))
proj_dir = os.path.dirname(script_dir)
tasks_file = os.path.join(proj_dir, 'conversion_tasks.md')
status_file = os.path.join(proj_dir, 'status.json')

# Parse task list (only tasks before the ARCHIVE section)
tasks = []
with open(tasks_file) as f:
    content = f.read()

# Stop at ARCHIVE section
main_content = content.split('# ARCHIVE')[0]
for m in re.finditer(r'^## Task: (.+)$', main_content, re.MULTILINE):
    tasks.append(m.group(1).strip())

if len(sys.argv) < 2:
    print("Usage: get_task.py <task-title|next|list>")
    sys.exit(1)

arg = ' '.join(sys.argv[1:])

if arg == 'list':
    for i, t in enumerate(tasks):
        print(f"  {i+1:2d}. {t}")
elif arg == 'next':
    try:
        with open(status_file) as f:
            status = json.load(f)
        current = status.get('task', '')
        if current in tasks:
            idx = tasks.index(current)
            if idx + 1 < len(tasks):
                print(f"Next task: {tasks[idx + 1]}")
            else:
                print("All tasks completed!")
        else:
            print(f"Current task '{current}' not found in list.")
            print("Run with 'list' to see all tasks.")
    except FileNotFoundError:
        print(f"status.json not found at {status_file}")
else:
    # Strip quotes if provided
    arg = arg.strip("'\"")
    if arg in tasks:
        idx = tasks.index(arg)
        print(f"Task {idx+1}/{len(tasks)}: {arg}")
        # Print task body from tasks_file
        pattern = re.compile(
            r'^## Task: ' + re.escape(arg) + r'$(.+?)(?=^## Task: |\Z)',
            re.MULTILINE | re.DOTALL
        )
        m = pattern.search(content)
        if m:
            print(m.group(1)[:500])
    else:
        print(f"Task not found: {arg}")
        print("Available tasks:")
        for t in tasks:
            print(f"  {t}")
