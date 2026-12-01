# <Project name>

## What this is
One or two sentences: the question, deliverable or system this project is for.

## Stack
- Language and version:
- Key libraries:
- Data location:

## Commands
- Setup: `uv sync`
- Run: `uv run python main.py`
- Test: `uv run pytest`
- Build document: `tectonic main.tex`

Delete the lines that do not apply.

## Conventions
- Commits: Conventional Commits, e.g. `feat: add loader`, `fix(parser): handle empty file`. The commit-msg hook enforces this.
- Branches: `feat/`, `fix/`, `docs/`, `chore/`, `refactor/`, `test/`. The pre-push hook enforces this.
- Never commit `.env` or keys. The pre-commit hook blocks them.

## Notes for Claude
- Multi-step work: planner writes the plan, executor runs each step, reviewer checks before we call it done.
- Never commit or push unless asked.
- Keep this file to project facts. Personal voice and rules live in `~/.claude/CLAUDE.md`.
