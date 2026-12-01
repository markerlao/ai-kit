# Maintenance

## Weekly task (automatic)

A scheduled task in the Claude desktop app, **ai-kit weekly update**, runs every Sunday at about 10:00. If the app is closed then, it runs the next time you open it.

| Step | What it does | Needs you? |
|---|---|---|
| Sync | `git pull` on `~/ai-kit` (skipped if you have uncommitted edits) | No |
| Upgrade | `brew upgrade uv tectonic gh`, `uv tool upgrade zotero-mcp-server` | No |
| Health check | runs `tests/test_hooks.sh` | Only if it fails |
| Suggestions | reads your past week of sessions, finds preferences you repeated 2+ times, opens a PR adding them | Review and merge the PR |

It never pushes to `main` and never merges. The repo is public, so suggestions are written as generic rules, never quoted from your chats.

Manage it in the app sidebar under **Scheduled**. The full prompt is in `docs/weekly-task-prompt.md`. On a new computer, recreate it by asking Claude: "create a weekly scheduled task from ~/ai-kit/docs/weekly-task-prompt.md".

## Manual changes

- Tell Claude "add this to my kit: ..." and it edits, commits and pushes.
- Or edit files in `~/ai-kit` yourself, then commit and push. The symlinks mean changes apply straight away.
- On another computer: `git -C ~/ai-kit pull`.
