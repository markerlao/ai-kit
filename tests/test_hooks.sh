#!/usr/bin/env bash
# Tests the git hooks in templates/project/.githooks against a throwaway repo.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
HOOKS="$(cd "$HERE/../templates/project/.githooks" && pwd)"

PASS=0
FAIL=0
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# check <pass|fail> <name> <command...>
# Runs the command in the test repo and compares its exit status with the expectation.
check() {
  local expect="$1" name="$2"
  shift 2
  local rc=0 got
  "$@" >"$TMP/out.txt" 2>&1 || rc=$?
  got=fail
  [ "$rc" -eq 0 ] && got=pass
  if [ "$got" = "$expect" ]; then
    echo "PASS: $name"
    PASS=$((PASS + 1))
  else
    echo "FAIL: $name (expected $expect, got $got)"
    sed 's/^/    /' "$TMP/out.txt"
    FAIL=$((FAIL + 1))
  fi
}

REPO="$TMP/repo"
mkdir "$REPO"
cd "$REPO"
git init -q -b main
git config user.name "Test User"
git config user.email "test@example.com"
git config core.hooksPath "$HOOKS"

check pass "commit: valid Conventional Commit subject" \
  git commit -q --allow-empty -m "feat(parser): add CSV header detection"

check fail "commit: invalid subject rejected" \
  git commit -q --allow-empty -m "stuff"

printf 'API_URL=https://example.com\n' > .env
git add .env
check fail "pre-commit: staged .env blocked" \
  git commit -q -m "feat: add env settings"
git reset -q -- .env
rm -f .env

printf 'KEY = "%s%s"\n' AKIA ABCDEFGHIJKLMNOP > config.py
git add config.py
check fail "pre-commit: AWS access key pattern blocked" \
  git commit -q -m "feat: add config"
git reset -q -- config.py
rm -f config.py

printf 'API_URL=\n' > .env.example
git add .env.example
check pass "pre-commit: .env.example allowed" \
  git commit -q -m "docs: add env example"

git checkout -q -b bad_name
check fail "pre-push: branch without prefix blocked" \
  "$HOOKS/pre-push"

git checkout -q -b feat/ok
check pass "pre-push: feat/ branch allowed" \
  "$HOOKS/pre-push"

echo
echo "Passed: $PASS  Failed: $FAIL"
[ "$FAIL" -eq 0 ]
