#!/usr/bin/env bash
# Check dotfiles_install and skills_update in a throwaway HOME: bash tests/dotfiles_install.sh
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

export WORKSPACE=$tmp/ws
commit() { git -C "$1" add . && git -C "$1" -c user.name=test -c user.email=test@example.com commit -qm "$2"; }
git init -q "$WORKSPACE/dotfiles"
git -C "$WORKSPACE/dotfiles" remote add origin "$tmp/remote/dotfiles.git"
git init -q "$tmp/remote/skills.git"
mkdir -p "$tmp/remote/skills.git/skills/one" "$tmp/remote/skills.git/skills/mine" "$HOME/.claude/skills/mine"
echo one > "$tmp/remote/skills.git/skills/one/SKILL.md"
echo theirs > "$tmp/remote/skills.git/skills/mine/SKILL.md"
commit "$tmp/remote/skills.git" first
skills_update > /dev/null 2>&1 || fail "skills not cloned"
[ "$(readlink "$HOME/.claude/skills/one")" = "$WORKSPACE/skills/skills/one" ] || fail "skill not linked"
[ ! -L "$HOME/.claude/skills/mine" ] && [ ! -e "$HOME/.claude/skills/mine/SKILL.md" ] || fail "existing skill replaced"

mkdir "$tmp/remote/skills.git/skills/two"
echo two > "$tmp/remote/skills.git/skills/two/SKILL.md"
commit "$tmp/remote/skills.git" second
skills_update > /dev/null 2>&1 || fail "skills not pulled"
[ "$(cat "$HOME/.claude/skills/two/SKILL.md")" = two ] || fail "new skill not linked after a pull"
[ ! -e "$WORKSPACE/skills/skills/one/one" ] || fail "link created inside a skill"

ln -s /nowhere "$HOME/.claude/skills/other"
git -C "$tmp/remote/skills.git" mv skills/two skills/three
commit "$tmp/remote/skills.git" third
skills_update > /dev/null 2>&1 || fail "renamed skill not pulled"
[ ! -L "$HOME/.claude/skills/two" ] || fail "link to a renamed skill kept"
[ -e "$HOME/.claude/skills/three/SKILL.md" ] && [ -e "$HOME/.claude/skills/one/SKILL.md" ] || fail "valid skill link removed"
[ -L "$HOME/.claude/skills/other" ] && [ -d "$HOME/.claude/skills/mine" ] || fail "skill from elsewhere removed"
echo "ok"
