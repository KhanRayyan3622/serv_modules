#!/usr/bin/env python3
"""
get_task.py — navigate the conversion task list.

Usage:
  get_task.py '<task-title>'   Print instructions for the named task
  get_task.py next             Print the task after the current one (from status.json)
"""
import json, os, re, sys

WORKDIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TASKS_FILE = os.path.join(WORKDIR, "conversion_tasks.md")
STATUS_FILE = os.path.join(WORKDIR, "status.json")

def load_tasks():
    with open(TASKS_FILE) as f:
        text = f.read()
    # Split on ## Task: headings
    parts = re.split(r'^## Task: ', text, flags=re.MULTILINE)
    tasks = {}
    order = []
    for part in parts[1:]:
        lines = part.split('\n', 1)
        title = lines[0].strip()
        body = lines[1] if len(lines) > 1 else ''
        tasks[title] = body
        order.append(title)
    return tasks, order

def current_task():
    if os.path.exists(STATUS_FILE):
        with open(STATUS_FILE) as f:
            d = json.load(f)
        return d.get('task', 'Preparation')
    return 'Preparation'

def main():
    args = sys.argv[1:]
    if not args:
        print(__doc__)
        return

    tasks, order = load_tasks()

    query = ' '.join(args)
    if query.lower() == 'next':
        cur = current_task()
        if cur in order:
            idx = order.index(cur)
            if idx + 1 < len(order):
                nxt = order[idx + 1]
                print(f"## Task: {nxt}\n")
                print(tasks[nxt])
            else:
                print("All tasks complete.")
        else:
            print(f"Unknown current task {cur!r}. Tasks: {order}")
        return

    # Find by name (case-insensitive partial match)
    query_clean = query.strip("'\"")
    for title in order:
        if title.lower() == query_clean.lower() or query_clean.lower() in title.lower():
            print(f"## Task: {title}\n")
            print(tasks[title])
            return
    print(f"Task not found: {query_clean!r}")
    print(f"Available tasks: {order}")

if __name__ == '__main__':
    main()
