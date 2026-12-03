#!/usr/bin/env bash
# Check dotfiles_install in a throwaway HOME: bash tests/dotfiles_install.sh
set -eu

fns=$(cd "$(dirname "$0")/.." && pwd)/.functions
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME=$tmp/home
repo=$tmp/dotfiles-test
mkdir -p "$HOME/.zshrc.bak" "$repo/.claude" "$repo/.github"

git init -q "$repo"
echo alias > "$repo/.alias"
echo zshrc > "$repo/.zshrc"
echo ci > "$repo/.github/ci.yml"
git -C "$repo" add .alias .zshrc .github
echo untracked > "$repo/.claude/settings.local.json"
echo old > "$HOME/.alias"
echo old > "$HOME/.zshrc"
mkdir "$HOME/.claude"

source "$fns"
dotfiles_install "$repo"

fail() { echo "FAIL: $*" >&2; exit 1; }
[ "$(readlink "$HOME/.alias")" = "$repo/.alias" ] || fail ".alias not linked"
[ "$(cat "$HOME/.alias.bak")" = old ] || fail ".alias not backed up"
[ "$(cat "$HOME/.zshrc.bak")" = old ] && [ -d "$HOME/.zshrc.bak.~1~" ] || fail "existing .zshrc.bak not kept as .zshrc.bak.~1~"
[ -d "$HOME/.claude" ] && [ ! -L "$HOME/.claude" ] || fail "untracked .claude linked"
[ ! -e "$HOME/.github" ] || fail "repo config .github linked"
echo "ok"
