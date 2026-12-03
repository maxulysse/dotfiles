#!/usr/bin/env bash
# Check dotfiles_install in a throwaway HOME: bash tests/dotfiles_install.sh
set -eu

fns=$(cd "$(dirname "$0")/.." && pwd)/.functions
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME=$tmp/home
repo=$tmp/dotfiles-test
mkdir -p "$HOME/.zshrc.bak" "$repo/.claude"

git init -q "$repo"
echo alias > "$repo/.alias"
echo zshrc > "$repo/.zshrc"
git -C "$repo" add .alias .zshrc
echo untracked > "$repo/.claude/settings.local.json"
echo old > "$HOME/.alias"
echo old > "$HOME/.zshrc"
mkdir "$HOME/.claude"

source "$fns"
dotfiles_install "$repo" 2> "$tmp/err"

fail() { echo "FAIL: $*" >&2; exit 1; }
[ "$(readlink "$HOME/.alias")" = "$repo/.alias" ] || fail ".alias not linked"
[ "$(cat "$HOME/.alias.bak")" = old ] || fail ".alias not backed up"
[ ! -L "$HOME/.zshrc" ] && [ "$(cat "$HOME/.zshrc")" = old ] || fail ".zshrc replaced although .zshrc.bak exists"
grep -q "skipping .zshrc" "$tmp/err" || fail "no warning for .zshrc"
[ -d "$HOME/.claude" ] && [ ! -L "$HOME/.claude" ] || fail "untracked .claude linked"
echo "ok"
