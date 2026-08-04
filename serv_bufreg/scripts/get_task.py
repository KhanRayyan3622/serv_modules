#!/usr/bin/env python3
"""
get_task.py - Print a task from conversion_tasks.md
Usage:
  get_task.py 'Task Name'   # print specific task
  get_task.py next          # print next task after current (from status.json)
"""
import sys, json, os, re

proj_dir = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
tasks_file = os.path.join(proj_dir, "conversion_tasks.md")

with open(tasks_file) as f:
    content = f.read()

# Parse tasks
tasks = re.split(r'\n## Task: ', content)
task_names = []
task_bodies = {}
for t in tasks[1:]:
    lines = t.split('\n')
    name = lines[0].strip()
    task_names.append(name)
    task_bodies[name] = t

arg = ' '.join(sys.argv[1:]) if len(sys.argv) > 1 else 'next'

if arg == 'next':
    status_file = os.path.join(proj_dir, "status.json")
    if os.path.exists(status_file):
        with open(status_file) as f:
            status = json.load(f)
        current = status.get("task", "")
        if current in task_names:
            idx = task_names.index(current)
            if idx + 1 < len(task_names):
                next_task = task_names[idx + 1]
                print(f"Next task: {next_task}")
                print(task_bodies[next_task])
            else:
                print("All tasks complete!")
        else:
            print(f"Current task '{current}' not found. Available tasks:")
            for n in task_names:
                print(f"  {n}")
    else:
        print("No status.json found.")
elif arg in task_bodies:
    print(task_bodies[arg])
else:
    print(f"Task '{arg}' not found. Available tasks:")
    for n in task_names:
        print(f"  {n}")
