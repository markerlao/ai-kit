# ai-kit build spec (written by Opus, executed by Haiku)

Root: ./ai-kit (all paths below relative to it). Placeholder `markerlao` = owner's GitHub username (substituted later; use literally).
Style rules for every file: plain, short, no filler, no emoji. British spelling in prose. Shell scripts: `#!/usr/bin/env bash`, `set -euo pipefail`, macOS (zsh user, Homebrew at /opt/homebrew), idempotent (safe to re-run).

## Owner decisions (from quiz)
- Projects: Python/data/ML + essays/posters/reflections (LaTeX).
- LaTeX: Tectonic (`brew install tectonic`). Citations: numbered in-text, APA-style bibliography -> `\usepackage[numbers]{natbib}` + `\bibliographystyle{apalike}` + bibtex (works in tectonic).
- Routing: Opus plans/reviews, Haiku explores/executes, Sonnet writes prose.
- Plugins to install everywhere: ponytail@ponytail (git https://github.com/dietrichgebert/ponytail.git), jmo-workflow, jmo-neon, jmo-stripe, jmo-supabase @jmo-skills (git https://github.com/23jmo/jmo-skills.git), plus this kit: ai-kit@ai-kit (github markerlao/ai-kit).
- Skills: humanizer (claude.ai account skill, syncs automatically, nothing to install); ui-ux-pro-max (third-party, NOT vendored; install from upstream https://github.com/nextlevelbuilder/ui-ux-pro-max-skill); remove-ai-marks (local skill, origin unknown, NOT vendored; install.sh leaves existing ~/.claude/skills alone).
- Git: Conventional Commits (commit-msg hook), branch naming feat/ fix/ docs/ chore/ refactor/ test/ (pre-push or documented), pre-commit secret scan.
- MCP: Canva + Google Workspace = claude.ai connectors (Settings -> Connectors), nothing in files. Zotero = project .mcp.json, install `uv tool install zotero-mcp-server`, Zotero 7: Settings -> Advanced -> "Allow other applications on this computer to communicate with Zotero".
- Install: both a Claude plugin AND scripts/install.sh. Public repo `ai-kit`.

## File list and owner agent

### Agent A: plugin, agents, latex skill
- `.claude-plugin/plugin.json`: {"name":"ai-kit","version":"0.1.0","description":"Personal Claude Code base kit: routed subagents, LaTeX skill, project template","author":{"name":"markerlao"}}
- `.claude-plugin/marketplace.json`: {"name":"ai-kit","owner":{"name":"markerlao"},"plugins":[{"name":"ai-kit","source":"./","description":"..."}]}
- `agents/planner.md` (model: opus; tools: Read, Grep, Glob, Bash, WebSearch): breaks a task into small, independently executable steps with exact files and acceptance checks; decides keep/cut; never edits files. Output: numbered plan, each step tagged with which agent should run it.
- `agents/reviewer.md` (model: opus; tools: Read, Grep, Glob, Bash): reviews a diff/output against the plan for correctness, missing edge cases, over-engineering; reports findings ranked, does not fix.
- `agents/explorer.md` (model: haiku; tools: Read, Grep, Glob, Bash): read-only codebase/file search, returns conclusions with file:line refs, not dumps.
- `agents/executor.md` (model: haiku; tools: Read, Write, Edit, Bash, Grep, Glob): executes ONE well-specified step from a plan exactly; minimal diff; runs the step's check; reports what changed and check result; stops and reports if the spec is ambiguous instead of guessing.
- `agents/writer.md` (model: sonnet; tools: Read, Write, Edit): drafts/rewrites essays, posters, reflections in the owner's voice; must read and follow the "My writing voice" section of ~/.claude/CLAUDE.md; picks academic vs reflective register.
  Agent file format: YAML frontmatter `name`, `description` (one sentence saying WHEN to use it), `model`, `tools` (comma-separated), then a short system prompt body (<= 25 lines).
- `skills/latex-doc/SKILL.md`: frontmatter name: latex-doc, description: when user wants a PDF document/essay/report/poster in LaTeX. Body: copy `template.tex` + `refs.bib` from the skill dir into the project if no .tex exists, write content, compile with `tectonic main.tex` (bibtex runs automatically), fix errors from the log, open with `open main.pdf`. Citation rule: numbered in-text `\citep{key}` -> [1], apalike bibliography. Figures: `\begin{figure}...\label{fig:x}` referenced inline as "(Figure~\ref{fig:x})". If `tectonic` missing, tell user to run `brew install tectonic`.
- `skills/latex-doc/template.tex`: article, 11pt, a4paper, geometry 2.5cm, lmodern+T1, microtype, graphicx, hyperref, `\usepackage[numbers]{natbib}`, title/author/date placeholders, one section, one example \citep, `\bibliographystyle{apalike}\bibliography{refs}`. Must compile with tectonic.
- `skills/latex-doc/refs.bib`: one example @article entry (key rawls1993) for John Rawls, Political Liberalism, 1993, Columbia University Press (@book).

### Agent B: project template + tests
- `templates/project/CLAUDE.md`: short project memory skeleton: `# <Project name>`, sections "What this is", "Stack", "Commands" (e.g. `uv run ...`, `tectonic main.tex`), "Conventions" (points to Conventional Commits + branch names), "Notes for Claude" (use planner->executor routing for multi-step work; never commit unless asked). <= 40 lines.
- `templates/project/.gitignore`: Python (.venv, __pycache__, *.pyc, .ipynb_checkpoints), LaTeX build (*.aux *.log *.out *.bbl *.blg *.toc *.synctex.gz), .DS_Store, .env, .env.*, !.env.example, .claude/settings.local.json.
- `templates/project/.mcp.json`: {"mcpServers":{"zotero":{"command":"zotero-mcp","env":{"ZOTERO_LOCAL":"true"}}}}
- `templates/project/.githooks/commit-msg`: bash; reject unless first line matches `^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-z0-9._/-]+\))?!?: .{1,72}$`; allow messages starting with `Merge ` or `Revert "` ; on reject print the rule and an example, exit 1. Executable.
- `templates/project/.githooks/pre-commit`: bash; (1) block staged files named `.env` or `.env.*` except `.env.example`; (2) scan staged added lines (`git diff --cached -U0`) for patterns: `sk-ant-[A-Za-z0-9_-]{20,}`, `sk-[A-Za-z0-9]{32,}`, `AKIA[0-9A-Z]{16}`, `ghp_[A-Za-z0-9]{36}`, `github_pat_[A-Za-z0-9_]{50,}`, `-----BEGIN [A-Z ]*PRIVATE KEY-----`, `xox[baprs]-[A-Za-z0-9-]{10,}`; print file + pattern (never the secret value) and exit 1. Bypass note: `git commit --no-verify` only if a false positive. Executable.
- `templates/project/.githooks/pre-push`: bash; read current branch; allow main, master, and `^(feat|fix|docs|chore|refactor|test|perf|ci|build)/[a-z0-9._-]+$`; otherwise print rule and exit 1. Executable.
- `tests/test_hooks.sh`: bash; creates a temp git repo (mktemp -d), sets `core.hooksPath` to the template hooks dir (absolute path), then asserts: good commit msg passes, bad msg fails, staged `.env` fails, staged file containing a fake AWS key (AKIA + 16 caps) fails, `.env.example` passes; branch-name check by running pre-push directly after `git checkout -b bad_name` (fails) and `git checkout -b feat/ok` (passes). Prints PASS/FAIL per case, exits non-zero if any fail. Configure user.name/email locally in the temp repo. Executable.

### Agent C: global config + scripts
- `global/CLAUDE.md`: start with the full contents of `.voice-source.md` (the owner's existing global CLAUDE.md, copy verbatim), then append sections:
  `# Model routing` - For multi-step work: use `planner` (Opus) to plan, `executor` (Haiku) for each step, `explorer` (Haiku) for searches, `writer` (Sonnet) for prose, `reviewer` (Opus) before declaring done. Trivial tasks: just do them.
  `# Git` - Conventional Commits; branches feat/ fix/ docs/ chore/ refactor/ test/; never commit or push unless asked; never commit .env or keys.
  `# Documents` - LaTeX via the latex-doc skill and tectonic; numbered citations, APA bibliography. Slides: Canva connector; Google Docs/Slides via Google Workspace connector; references via Zotero MCP.
  `# Token saving` - Read only what's needed; prefer explorer for broad searches; keep project facts in the project CLAUDE.md so they are not re-explained.
- `global/settings.json`: valid JSON: {"model":"sonnet","enableWorkflows":true,"enabledPlugins":{"ponytail@ponytail":true,"jmo-workflow@jmo-skills":true,"jmo-neon@jmo-skills":true,"jmo-stripe@jmo-skills":true,"jmo-supabase@jmo-skills":true,"ai-kit@ai-kit":true},"extraKnownMarketplaces":{"ponytail":{"source":{"source":"git","url":"https://github.com/dietrichgebert/ponytail.git"}},"jmo-skills":{"source":{"source":"git","url":"https://github.com/23jmo/jmo-skills.git"}},"ai-kit":{"source":{"source":"github","repo":"markerlao/ai-kit"}}}}
- `scripts/install.sh`: KIT_DIR = repo root resolved from script location. Steps, each printing `[ok]`/`[install]`/`[skip]`:
  1. Require macOS + Homebrew (if brew missing, print the official install one-liner and exit 1; do not auto-run it).
  2. For each of git gh uv tectonic: `command -v` else `brew install <pkg>`. python3: if missing, `uv python install`. Zotero MCP: if `zotero-mcp` missing and uv present, `uv tool install zotero-mcp-server`. Flag `--no-deps` skips step 2.
  3. Link config: for CLAUDE.md and settings.json in ~/.claude: if the target exists and is not already a symlink to the kit file, move it to `~/.claude/backups/<name>.<timestamp>.bak` and print that; then `ln -sfn "$KIT_DIR/global/<name>" ~/.claude/<name>`.
  4. Print next steps: `gh auth login` if `gh auth status` fails; restart Claude Code so plugins in settings.json install; enable Canva + Google Workspace in claude.ai Settings -> Connectors; Zotero setting; ui-ux-pro-max upstream link.
  Must never delete files; only back up.
- `scripts/new-project.sh <dir>`: refuse if dir exists and non-empty; `mkdir -p`; copy `templates/project/.` into it (cp -R, includes dotfiles); `git init -b main`; `git config core.hooksPath .githooks`; replace `<Project name>` in CLAUDE.md with the dir basename; flag `--latex` also copies skills/latex-doc/template.tex as main.tex and refs.bib; flag `--python` runs `uv init --bare` if uv exists. Print what was created. Initial commit NOT made.

### Agent D: docs
- `README.md`: what the kit is (one paragraph), the tree (match the file list above, plus docs/), Quick start: (1) `git clone https://github.com/markerlao/ai-kit ~/ai-kit` (2) `~/ai-kit/scripts/install.sh` (3) `~/ai-kit/scripts/new-project.sh ~/code/my-thing --python` or `--latex`. Plugin-only install: `/plugin marketplace add markerlao/ai-kit` then `/plugin install ai-kit@ai-kit`. Links to each doc. "Updating": edit files in the repo, `git pull` on other machines; symlinks mean ~/.claude updates instantly. Short.
- `docs/model-routing.md`: table agent | model | tools | use when; the flow planner -> executor(s) -> reviewer; how to call (`use the planner agent to ...`); why (cost: Haiku cheapest, Opus for judgment); how to change a model (edit `model:` in agents/*.md).
- `docs/git-conventions.md`: commit types table with one example each, scope, breaking `!`, branch naming, the three hooks and what each blocks, how to bypass (`--no-verify`, sparingly), how hooks are enabled (`core.hooksPath .githooks`, done by new-project.sh), for an existing repo: copy .githooks and run the config command.
- `docs/latex.md`: tectonic install, compile command, citation style (numbered + apalike) with example, figure referencing, Overleaf compatibility note (files compile on Overleaf with pdfLaTeX too).
- `docs/mcp-and-connectors.md`: table: Canva / Google Workspace (claude.ai connectors, how to enable, account-level so they work in every project), Zotero (local MCP via .mcp.json, install, Zotero 7 setting, first-run approval prompt in Claude Code). Mention that MCP servers needing auth are authorised via `/mcp`.
- `docs/inventory.md`: everything the kit sets up: plugins (name, source, what for: ponytail = minimal-code mode; jmo-workflow = interview/better-ui/animate etc.; jmo-neon/stripe/supabase = backend service integrations), skills (latex-doc in kit; humanizer account-synced; ui-ux-pro-max upstream; remove-ai-marks local), agents, hooks, CLI tools installed by install.sh. Plus a "How to add something" section: new skill -> skills/<name>/SKILL.md; new agent -> agents/<name>.md; new global rule -> global/CLAUDE.md; new plugin -> global/settings.json enabledPlugins (+ marketplace).
