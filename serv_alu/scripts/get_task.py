#!/usr/bin/env python3
"""
get_task.py — Navigate conversion_tasks.md.

Usage:
  get_task.py next          Print the task after the one in status.json
  get_task.py '<title>'     Print the full text of the named task
"""
import sys, json, re, os

TASKS_FILE = os.path.join(os.path.dirname(__file__), '..', 'conversion_tasks.md')
STATUS_FILE = os.path.join(os.path.dirname(__file__), '..', 'status.json')

def load_tasks():
    with open(TASKS_FILE) as f:
        content = f.read()
    tasks = re.findall(r'^## Task: (.+)$', content, re.MULTILINE)
    return tasks

def main():
    tasks = load_tasks()
    if len(sys.argv) < 2:
        print("Usage: get_task.py next | get_task.py '<title>'"); sys.exit(1)

    arg = sys.argv[1]
    if arg == 'next':
        with open(STATUS_FILE) as f:
            status = json.load(f)
        current = status.get('task', '')
        try:
            idx = tasks.index(current)
        except ValueError:
            print(f"Task '{current}' not found in task list"); sys.exit(1)
        if idx + 1 < len(tasks):
            print(f"Next task: {tasks[idx+1]}")
        else:
            print("No more tasks.")
    else:
        # Print task by title
        with open(TASKS_FILE) as f:
            content = f.read()
        pattern = rf'^## Task: {re.escape(arg)}.*?(?=^## Task:|\Z)'
        m = re.search(pattern, content, re.MULTILINE | re.DOTALL)
        if m:
            print(m.group(0))
        else:
            print(f"Task '{arg}' not found.")

if __name__ == '__main__':
    main()
