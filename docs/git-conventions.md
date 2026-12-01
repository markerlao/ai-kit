# Git conventions

Commits follow Conventional Commits. Branches use a type prefix. Three git hooks enforce both, plus a secret scan.

## Commit types

| Type | Use for | Example |
|------|---------|---------|
| `feat` | New behaviour | `feat(parser): accept quoted fields` |
| `fix` | Bug fix | `fix(cli): handle empty input` |
| `docs` | Documentation only | `docs: explain install step` |
| `style` | Formatting, no logic change | `style: run black` |
| `refactor` | Restructure, same behaviour | `refactor(io): split loader` |
| `perf` | Speed or memory improvement | `perf(sim): cache kernel matrix` |
| `test` | Add or change tests | `test: cover empty dataset` |
| `build` | Build system or dependencies | `build: pin tectonic version` |
| `ci` | CI configuration | `ci: run tests on push` |
| `chore` | Maintenance | `chore: ignore build output` |
| `revert` | Undo a commit | `revert: feat(parser): accept quoted fields` |

### Scope

Optional, in brackets: `feat(parser): ...`. Lowercase letters, digits, `.`, `_`, `/` and `-` only.

### Breaking changes

Add `!` after the type or scope: `feat(api)!: rename output field`.

### Rules

- Description: 1 to 72 characters after the colon.
- Merge commits (`Merge ...`) and reverts (`Revert "..."`) are allowed as they are.

## Branch names

| Prefix | Use for |
|--------|---------|
| `feat/` | New features |
| `fix/` | Bug fixes |
| `docs/` | Documentation |
| `chore/` | Maintenance |
| `refactor/` | Restructuring |
| `test/` | Tests |

Example: `feat/csv-export`. The part after the slash uses lowercase letters, digits, `.`, `_` and `-`.

`main` and `master` are always allowed.

## Hooks

| Hook | Blocks |
|------|--------|
| `commit-msg` | Messages that do not match the Conventional Commits pattern |
| `pre-commit` | Staged `.env` or `.env.*` files (except `.env.example`), and staged lines that match API key or private key patterns |
| `pre-push` | Pushing a branch whose name does not match the prefix rule |

The secret scan prints the file and the pattern name. It never prints the value.

## Bypass

```bash
git commit --no-verify
```

Use this only for a confirmed false positive. Do not use it to skip a real secret.

## Enabling hooks

`scripts/new-project.sh` sets this for new projects:

```bash
git config core.hooksPath .githooks
```

### Existing repo

1. Copy the hooks from the template:
   ```bash
   cp -R ~/ai-kit/templates/project/.githooks ./.githooks
   chmod +x .githooks/*
   ```
2. Point git at them:
   ```bash
   git config core.hooksPath .githooks
   ```

### Testing the hooks

```bash
~/ai-kit/tests/test_hooks.sh
```
