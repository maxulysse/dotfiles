#!/usr/bin/env bash
# Check dotfiles_install in a throwaway HOME: bash tests/dotfiles_install.sh
set -eu

fns=$(cd "$(dirname "$0")/.." && pwd)/home/.functions
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME=$tmp/home
repo=$tmp/dotfiles-test
mkdir -p "$HOME/.zshrc.bak" "$HOME/.config" "$repo/home/.claude" "$repo/home/.config/app" "$repo/.github"

git init -q "$repo"
echo alias > "$repo/home/.alias"
echo zshrc > "$repo/home/.zshrc"
echo app > "$repo/home/.config/app/app.conf"
echo ci > "$repo/.github/ci.yml"
git -C "$repo" add home/.alias home/.zshrc home/.config .github
echo untracked > "$repo/home/.claude/settings.local.json"
echo old > "$HOME/.alias"
echo old > "$HOME/.zshrc"
mkdir "$HOME/.claude"
echo mine > "$HOME/.config/other.conf"

source "$fns"
dotfiles_install "$repo"

fail() { echo "FAIL: $*" >&2; exit 1; }
[ "$(readlink "$HOME/.alias")" = "$repo/home/.alias" ] || fail ".alias not linked"
[ "$(cat "$HOME/.alias.bak")" = old ] || fail ".alias not backed up"
[ "$(cat "$HOME/.zshrc.bak")" = old ] && [ -d "$HOME/.zshrc.bak.~1~" ] || fail "existing .zshrc.bak not kept as .zshrc.bak.~1~"
[ -d "$HOME/.claude" ] && [ ! -L "$HOME/.claude" ] || fail "untracked .claude linked"
[ ! -e "$HOME/.github" ] || fail ".github outside home/ linked"
[ ! -L "$HOME/.config" ] && [ "$(cat "$HOME/.config/other.conf")" = mine ] || fail "~/.config replaced"
[ "$(readlink "$HOME/.config/app/app.conf")" = "$repo/home/.config/app/app.conf" ] || fail "nested file not linked"
echo "ok"
