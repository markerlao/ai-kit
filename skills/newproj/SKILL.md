---
name: newproj
description: Create a new project folder from the ai-kit template. Use for /newproj, or when the user asks to start, create or set up a new project, essay, report or repo.
argument-hint: <name or path> [--latex] [--python]
---

# New project

Arguments: $ARGUMENTS

Run `~/ai-kit/scripts/new-project.sh <path> [--latex] [--python]`.

- Path: a bare name means `~/Documents/<name>`. If no name was given, ask for one (and only that).
- Flags: use the ones given. If none, infer: essay, report, poster or anything ending in a PDF -> `--latex`; code, data or ML -> `--python`; unsure -> neither.
- The script refuses a non-empty folder; if so, say so and ask for another name.
- Afterwards: if the user described the project, fill in "What this is" in its CLAUDE.md. Reply with the path and one line: open a new Claude session in that folder to work on it.
- No initial commit unless asked.
