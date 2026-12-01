---
name: ai-kit-weekly
description: Pull ai-kit, upgrade its tools, run hook tests, and open a PR with suggested preference updates from the past week's sessions.
---

Weekly maintenance for my personal Claude Code kit at ~/ai-kit (GitHub repo markerlao/ai-kit, public). ~/.claude/CLAUDE.md and ~/.claude/settings.json are symlinks into ~/ai-kit/global/. Use absolute paths. Be brief.

## 1. Sync
- `cd ~/ai-kit && git status --porcelain`. If there are uncommitted changes, do NOT pull or touch them; note it in the report and skip to step 2.
- Otherwise `git checkout main && git pull --ff-only`. If it is not a fast-forward, stop syncing and report.

## 2. Upgrade tools (only these)
- `brew upgrade uv tectonic gh` (ignore "already installed" messages).
- `uv tool upgrade zotero-mcp-server`.
- Do not run `brew upgrade` with no arguments.

## 3. Health check
- `bash ~/ai-kit/tests/test_hooks.sh`. Report pass/fail counts; if anything fails, include the failing case names.

## 4. Suggest improvements (PR only, never main)
- Read my own messages (type "user", skip tool results) from Claude Code transcripts modified in the last 7 days: `find ~/.claude/projects -name '*.jsonl' -mtime -7`.
- Look for preferences or corrections I gave 2+ times (in different sessions if possible) that are NOT already covered by ~/ai-kit/global/CLAUDE.md, e.g. "use uv not pip", "stop using em dashes", "always APA 7th". Also note any repeated multi-step workflow that would make a good new skill.
- If you find at least one solid candidate:
  - `git checkout -b chore/kit-suggestions-$(date +%Y-%m-%d)` from up-to-date main.
  - Add each rule as one short line under the right heading in global/CLAUDE.md (match the existing style). For a new skill, add skills/<name>/SKILL.md with name/description frontmatter.
  - Commit with a Conventional Commit message (e.g. `chore(kit): add weekly preference suggestions`), push the branch, and open a PR with `gh pr create`. PR body: one bullet per change with a paraphrased reason ("asked for this in 3 sessions").
  - PRIVACY: the repo is public. Never quote my messages verbatim in commits or the PR, and never include names, emails, course or assignment details, file paths from my machine, or anything that looks like a secret. Write the rule generically.
  - Never add Claude as co-author: no `Co-Authored-By` trailer and no "Generated with Claude Code" line in commits or the PR.
  - Never merge the PR and never push to main. Switch back to main afterwards.
- If nothing clears the bar, make no branch or PR. That is a fine outcome.

## 5. Report
Five lines max: sync result, tool upgrades, test result, PR link or "no suggestions this week", anything that needs me.