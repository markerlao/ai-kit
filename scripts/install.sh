#!/usr/bin/env bash
# Sets up this Mac for the ai-kit: CLI tools, then links the global config into ~/.claude.
# Safe to re-run. Never deletes files: anything replaced is moved to ~/.claude/backups/.
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$CLAUDE_DIR/backups"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

SKIP_DEPS=0
for arg in "$@"; do
  case "$arg" in
    --no-deps) SKIP_DEPS=1 ;;
    -h | --help)
      echo "Usage: $(basename "$0") [--no-deps]"
      echo "  --no-deps  skip installing CLI tools; only link the config"
      exit 0
      ;;
    *)
      echo "[error] unknown option: $arg" >&2
      exit 2
      ;;
  esac
done

# 1. Platform and Homebrew
echo "== Platform"
if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "[error] this kit targets macOS." >&2
  exit 1
fi

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "[error] Homebrew is not installed. Install it yourself with:" >&2
  echo '  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"' >&2
  echo "Then re-run this script." >&2
  exit 1
fi
echo "[ok] Homebrew found"

# 2. CLI tools
if [[ "$SKIP_DEPS" -eq 1 ]]; then
  echo "[skip] tool install (--no-deps)"
else
  echo "== Tools"
  for pkg in git gh uv tectonic; do
    if command -v "$pkg" >/dev/null 2>&1; then
      echo "[skip] $pkg already installed"
    else
      echo "[install] brew install $pkg"
      brew install "$pkg"
    fi
  done

  if command -v python3 >/dev/null 2>&1; then
    echo "[skip] python3 already installed"
  elif command -v uv >/dev/null 2>&1; then
    echo "[install] uv python install"
    uv python install
  else
    echo "[skip] python3 missing and uv unavailable"
  fi

  if command -v zotero-mcp >/dev/null 2>&1; then
    echo "[skip] zotero-mcp already installed"
  elif command -v uv >/dev/null 2>&1; then
    echo "[install] uv tool install zotero-mcp-server"
    uv tool install zotero-mcp-server
  else
    echo "[skip] zotero-mcp: uv unavailable"
  fi
fi

# 3. Link global config into ~/.claude
echo "== Config links"
link_config() {
  local name="$1"
  local src="$KIT_DIR/global/$name"
  local dst="$CLAUDE_DIR/$name"

  mkdir -p "$CLAUDE_DIR"
  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    echo "[skip] $dst already linked"
    return
  fi
  if [[ -e "$dst" || -L "$dst" ]]; then
    mkdir -p "$BACKUP_DIR"
    mv "$dst" "$BACKUP_DIR/$name.$TIMESTAMP.bak"
    echo "[ok] backed up $dst to $BACKUP_DIR/$name.$TIMESTAMP.bak"
  fi
  ln -sfn "$src" "$dst"
  echo "[install] linked $dst -> $src"
}
link_config CLAUDE.md
link_config settings.json

# Protect this public repo: run the secret-scan hooks on commits to the kit itself.
git -C "$KIT_DIR" config core.hooksPath templates/project/.githooks
echo "[ok] kit repo uses its own git hooks"

# 3b. Shell shortcut: `newproj <name|path> [--latex] [--python]`
# A bare name goes to ~/Documents/<name>.
echo "== Shell shortcut"
ZSHRC="$HOME/.zshrc"
if grep -q '# ai-kit newproj' "$ZSHRC" 2>/dev/null; then
  echo "[skip] newproj already in $ZSHRC"
else
  cat >>"$ZSHRC" <<ZSH

# ai-kit newproj
newproj() {
  local d="\$1"; shift || true
  [[ "\$d" == */* ]] || d="\$HOME/Documents/\$d"
  "$KIT_DIR/scripts/new-project.sh" "\$d" "\$@" && cd "\$d"
}
ZSH
  echo "[install] added newproj to $ZSHRC (open a new terminal to use it)"
fi

# 3c. Archify diagram skill (no plugin marketplace, so it installs with the skills CLI)
echo "== Skills"
if [[ -e "$CLAUDE_DIR/skills/archify" ]]; then
  echo "[skip] archify already installed"
elif command -v npx >/dev/null 2>&1; then
  echo "[install] archify"
  npx -y skills add tt-a1i/archify -g -a claude-code -y || echo "[warn] archify install failed"
else
  echo "[skip] archify: npx missing. Install Node.js, then re-run."
fi

# 4. Next steps
echo "== Next steps"
if command -v gh >/dev/null 2>&1 && ! gh auth status >/dev/null 2>&1; then
  echo "- Run: gh auth login"
fi
echo "- Restart Claude Code so the plugins in settings.json install."
echo "- claude.ai Settings -> Connectors: enable Canva and Google Workspace."
echo "- Zotero 7: Settings -> Advanced -> enable 'Allow other applications on this computer to communicate with Zotero'."
echo "- Then run /mcp in Claude Code to authorise any MCP server that asks."
echo "- ui-ux-pro-max is not vendored. Install it from https://github.com/nextlevelbuilder/ui-ux-pro-max-skill"
echo "Done."
