#!/usr/bin/env bash
# Creates a new project from the ai-kit template.
# Usage: new-project.sh <dir> [--latex] [--python]
# Refuses to write into a non-empty directory. Makes no initial commit.
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE_DIR="$KIT_DIR/templates/project"
LATEX_DIR="$KIT_DIR/skills/latex-doc"

usage() {
  echo "Usage: $(basename "$0") <dir> [--latex] [--python]"
  echo "  --latex   add main.tex and refs.bib from the latex-doc skill"
  echo "  --python  run 'uv init --bare' if uv is installed"
}

LATEX=0
PYTHON=0
DEST=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --latex) LATEX=1 ;;
    --python) PYTHON=1 ;;
    -h | --help)
      usage
      exit 0
      ;;
    -*)
      echo "[error] unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
    *)
      if [[ -n "$DEST" ]]; then
        echo "[error] only one directory allowed" >&2
        exit 2
      fi
      DEST="$1"
      ;;
  esac
  shift
done

if [[ -z "$DEST" ]]; then
  usage >&2
  exit 2
fi

if [[ ! -d "$TEMPLATE_DIR" ]]; then
  echo "[error] template missing: $TEMPLATE_DIR" >&2
  exit 1
fi

if [[ -e "$DEST" && ! -d "$DEST" ]]; then
  echo "[error] $DEST exists and is not a directory" >&2
  exit 1
fi

if [[ -d "$DEST" && -n "$(ls -A "$DEST")" ]]; then
  echo "[error] $DEST exists and is not empty. Choose a new directory." >&2
  exit 1
fi

mkdir -p "$DEST"
DEST="$(cd "$DEST" && pwd)"
NAME="$(basename "$DEST")"

echo "== Copying template"
cp -R "$TEMPLATE_DIR/." "$DEST/"
chmod +x "$DEST"/.githooks/* 2>/dev/null || true
echo "[ok] template copied to $DEST"

if [[ -f "$DEST/CLAUDE.md" ]]; then
  escaped="$(printf '%s' "$NAME" | sed -e 's/[\/&|]/\\&/g')"
  tmp="$(mktemp)"
  sed "s|<Project name>|$escaped|g" "$DEST/CLAUDE.md" > "$tmp"
  cat "$tmp" > "$DEST/CLAUDE.md"
  rm -f "$tmp"
  echo "[ok] project name set to $NAME in CLAUDE.md"
fi

echo "== Git"
if [[ -d "$DEST/.git" ]]; then
  echo "[skip] already a git repo"
else
  git -C "$DEST" init -q -b main
  echo "[install] git init -b main"
fi
git -C "$DEST" config core.hooksPath .githooks
echo "[ok] core.hooksPath set to .githooks"

if [[ "$LATEX" -eq 1 ]]; then
  echo "== LaTeX"
  if [[ -e "$DEST/main.tex" ]]; then
    echo "[skip] main.tex already exists"
  else
    cp "$LATEX_DIR/template.tex" "$DEST/main.tex"
    echo "[install] main.tex"
  fi
  if [[ -e "$DEST/refs.bib" ]]; then
    echo "[skip] refs.bib already exists"
  else
    cp "$LATEX_DIR/refs.bib" "$DEST/refs.bib"
    echo "[install] refs.bib"
  fi
fi

if [[ "$PYTHON" -eq 1 ]]; then
  echo "== Python"
  if command -v uv >/dev/null 2>&1; then
    (cd "$DEST" && uv init --bare)
    echo "[install] uv init --bare"
  else
    echo "[skip] uv not installed. Run scripts/install.sh first."
  fi
fi

echo "== Created in $DEST"
(cd "$DEST" && find . -path ./.git -prune -o -type f -print | sort | sed 's|^\./|  |')
echo "Next: review the files, then make the first commit yourself."
