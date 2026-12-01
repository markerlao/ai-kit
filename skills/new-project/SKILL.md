---
name: new-project
description: Use when the user asks to start, create or set up a new project, essay, report or repo (e.g. "start a new LaTeX project called x").
---

# New project

Run `~/ai-kit/scripts/new-project.sh <path> [--latex] [--python]`.

- Path: if the user gives only a name, use `~/Documents/<name>`. Ask only if the name is missing.
- `--latex` for essays, reports, posters or anything ending in a PDF. `--python` for code, data or ML. Both is fine.
- The script refuses a non-empty folder; if so, tell the user and ask for another name.
- Afterwards: fill in "What this is" in the project's CLAUDE.md from what the user said, then tell them the path and that they can open a Claude session in it.
- Do not make an initial commit unless asked.
