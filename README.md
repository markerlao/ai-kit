# ai-kit

Personal base kit for Claude Code. It holds routed subagents (Opus plans and reviews, Haiku explores and executes, Sonnet writes prose), a LaTeX skill for essays and posters, a project template with git hooks, and global config. It installs as a Claude plugin and as a set of symlinks into `~/.claude`.

## Tree

```
ai-kit/
├── .claude-plugin/
│   ├── plugin.json          plugin manifest
│   └── marketplace.json     marketplace entry
├── agents/
│   ├── planner.md           Opus: breaks work into steps
│   ├── reviewer.md          Opus: reviews output, does not fix
│   ├── explorer.md          Haiku: read-only search
│   ├── executor.md          Haiku: runs one step from a plan
│   └── writer.md            Sonnet: prose in the owner's voice
├── skills/
│   ├── new-project/SKILL.md "start a new project" via Claude
│   └── latex-doc/
│       ├── SKILL.md         LaTeX document workflow
│       ├── template.tex     article template (tectonic)
│       └── refs.bib         example bibliography
├── templates/project/
│   ├── CLAUDE.md            project memory skeleton
│   ├── .gitignore
│   ├── .mcp.json            Zotero MCP server
│   └── .githooks/
│       ├── commit-msg       Conventional Commits check
│       ├── pre-commit       secret and .env scan
│       └── pre-push         branch name check
├── global/
│   ├── CLAUDE.md            global instructions (symlinked)
│   └── settings.json        plugins and marketplaces (symlinked)
├── scripts/
│   ├── install.sh           installs tools and links config
│   └── new-project.sh       creates a project from the template
├── tests/
│   └── test_hooks.sh        tests the git hooks
├── docs/
│   ├── model-routing.md
│   ├── git-conventions.md
│   ├── latex.md
│   ├── mcp-and-connectors.md
│   ├── inventory.md
│   ├── maintenance.md       weekly task and updating
│   └── build-spec.md        decisions from the setup quiz
└── README.md
```

## Everyday use

- New project from the terminal: `newproj my-essay --latex` (bare names go to `~/Documents/`). Or ask Claude: "start a new LaTeX project called my-essay".
- Change a preference: tell Claude "add this to my kit: ..." and it edits, commits and pushes.
- Weekly maintenance: a scheduled task in the Claude desktop app (see `docs/maintenance.md`).

## Quick start

1. Clone the repo:
   ```bash
   git clone https://github.com/markerlao/ai-kit ~/ai-kit
   ```
2. Run the installer (Homebrew required):
   ```bash
   ~/ai-kit/scripts/install.sh
   ```
3. Create a project:
   ```bash
   ~/ai-kit/scripts/new-project.sh ~/code/my-thing --python
   # or
   ~/ai-kit/scripts/new-project.sh ~/code/my-essay --latex
   ```

### Plugin-only install

If you only want the agents and skills, skip the installer:

```
/plugin marketplace add markerlao/ai-kit
/plugin install ai-kit@ai-kit
```

## Docs

| Doc | Covers |
|-----|--------|
| [docs/model-routing.md](docs/model-routing.md) | Which agent runs on which model, and the planner, executor, reviewer flow |
| [docs/git-conventions.md](docs/git-conventions.md) | Commit types, branch names, git hooks, bypass |
| [docs/latex.md](docs/latex.md) | Tectonic, compiling, numbered citations, figures |
| [docs/mcp-and-connectors.md](docs/mcp-and-connectors.md) | Canva, Google Workspace, Zotero |
| [docs/inventory.md](docs/inventory.md) | Everything the kit sets up, and how to add more |

## Updating

- Edit files in `~/ai-kit`. The symlinks in `~/.claude` point there, so changes apply straight away.
- On other machines, run `git pull` in `~/ai-kit`.
- Restart Claude Code after changing `settings.json` so plugins install.
