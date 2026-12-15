# Inventory

Everything the kit sets up, where it comes from, and what it is for.

## Plugins

Enabled in `global/settings.json`.

| Plugin | Source | Use for |
|--------|--------|---------|
| `ponytail@ponytail` | git: dietrichgebert/ponytail | Minimal-code mode: smallest working solution, no extra abstractions |
| `jmo-workflow@jmo-skills` | git: 23jmo/jmo-skills | Interview, better-ui, animate and related workflows |
| `jmo-neon@jmo-skills` | git: 23jmo/jmo-skills | Neon database integration |
| `jmo-stripe@jmo-skills` | git: 23jmo/jmo-skills | Stripe payments integration |
| `jmo-supabase@jmo-skills` | git: 23jmo/jmo-skills | Supabase backend integration |
| `diagram-design@diagram-design` | github: cathrynlavery/diagram-design | HTML and SVG diagrams for documents and slides |
| `ai-kit@ai-kit` | github: markerlao/ai-kit | This kit: agents, LaTeX skill |

## Skills

| Skill | Source | Notes |
|-------|--------|-------|
| `archify` | github.com/tt-a1i/archify | Architecture diagrams from a codebase. `install.sh` installs it |
| `latex-doc` | This kit (`skills/latex-doc/`) | Builds LaTeX documents with Tectonic |
| `humanizer` | claude.ai account | Syncs automatically. Nothing to install |
| `ui-ux-pro-max` | Upstream: github.com/nextlevelbuilder/ui-ux-pro-max-skill | Not vendored. Install from upstream |
| `remove-ai-marks` | Local skill, origin unknown | Not vendored. `install.sh` leaves an existing `~/.claude/skills` entry alone |

## Agents

Defined in `agents/`. Routing is in [model-routing.md](model-routing.md).

| Agent | Model |
|-------|-------|
| `planner` | opus |
| `reviewer` | opus |
| `explorer` | haiku |
| `executor` | haiku |
| `writer` | sonnet |

## Hooks

Git hooks in `templates/project/.githooks/`, enabled per project. See [git-conventions.md](git-conventions.md).

| Hook | Blocks |
|------|--------|
| `commit-msg` | Non-conventional commit messages |
| `pre-commit` | `.env` files and staged secret patterns |
| `pre-push` | Branch names outside the allowed prefixes |

## MCP servers and connectors

See [mcp-and-connectors.md](mcp-and-connectors.md).

| Server | Type |
|--------|------|
| Canva | claude.ai connector |
| Google Workspace | claude.ai connector |
| Zotero | Local, via project `.mcp.json` |

## CLI tools

Installed by `scripts/install.sh` (skip with `--no-deps`).

| Tool | Install method |
|------|----------------|
| git | `brew install git` if missing |
| gh | `brew install gh` if missing |
| uv | `brew install uv` if missing |
| tectonic | `brew install tectonic` if missing |
| python3 | `uv python install` if missing |
| zotero-mcp | `uv tool install zotero-mcp-server` if missing and `uv` is present |

## Adding something

| To add | Do this |
|--------|---------|
| A skill | Create `skills/<name>/SKILL.md` |
| An agent | Create `agents/<name>.md` with frontmatter (`name`, `description`, `model`, `tools`) |
| A global rule | Add it to `global/CLAUDE.md` |
| A plugin | Add it to `enabledPlugins` in `global/settings.json`. Add its marketplace to `extraKnownMarketplaces` if new |

Restart Claude Code after changing `settings.json`.
