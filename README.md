[![works badge](https://cdn.jsdelivr.net/gh/nikku/works-on-my-machine@v0.2.0/badge.svg)](https://github.com/nikku/works-on-my-machine)

# dotfiles

Shell configuration and guide to set up a new computer (Linux Mint, or [Omarchy](docs/OMARCHY.md)).

## Install the dotfiles

```bash
[ -d ~/workspace/dotfiles ] || git clone git@github.com:maxulysse/dotfiles.git ~/workspace/dotfiles
source ~/workspace/dotfiles/home/.functions && dotfiles_install ~/workspace/dotfiles
```

`dotfiles_install [dir]` symlinks each tracked file in `home/` of a `dotfiles*` repo, by default the current one, into `~`, creating folders as needed.
A file already in `~` is kept as `<file>.bak`, an older backup as `<file>.bak.~1~`.
Test it with `bash tests/dotfiles_install.sh`.
`dotfiles_update [name...]` clones or pulls `dotfiles*` repos in `~/workspace` (default: all cloned ones), then links their dotfiles.
Without names it also runs `skills_update`, which clones or pulls [skills](https://github.com/maxulysse/skills) and links each skill into `~/.claude/skills`, leaving skills already there alone and removing links to renamed or deleted ones.

Private aliases and functions (`~/.alias.private`, `~/.functions.private`) and secrets (`~/.secrets`) are not in this repo; they are sourced when present.

## Set up a new computer

- [Day 1](docs/DAY1.md): OS, shell, terminal, GitHub, Docker, Nextflow
- [Other tools](docs/TOOLS.md): install when needed
- [Omarchy](docs/OMARCHY.md): Arch equivalents of both

## Credits

- [oh-my-zsh](https://github.com/ohmyzsh/ohmyzsh)
- [antigen](https://github.com/zsh-users/antigen)
- [liquidprompt](https://github.com/liquidprompt/liquidprompt)
- [lp-jolly](https://nojhan.net/git/nojhan/lp-jolly)
