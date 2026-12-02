[![works badge](https://cdn.jsdelivr.net/gh/nikku/works-on-my-machine@v0.2.0/badge.svg)](https://github.com/nikku/works-on-my-machine)

# dotfiles

Shell configuration and guide to set up a new computer (Linux Mint).

## Install the dotfiles

```bash
[ -d ~/workspace/dotfiles ] || git clone git@github.com:maxulysse/dotfiles.git ~/workspace/dotfiles
~/workspace/dotfiles/install.sh
```

`install.sh` symlinks `.alias`, `.bashrc`, `.exports`, `.functions` and `.zshrc` into `~`.
A file already in `~` is kept as `<file>.bak`.

Private aliases and functions (`~/.alias.private`, `~/.functions.private`) and secrets (`~/.secrets`) are not in this repo; they are sourced when present.

## Set up a new computer

- [Day 1](docs/DAY1.md): OS, shell, terminal, GitHub, Docker, Nextflow
- [Other tools](docs/TOOLS.md): install when needed

## Credits

- [oh-my-zsh](https://github.com/ohmyzsh/ohmyzsh)
- [antigen](https://github.com/zsh-users/antigen)
- [liquidprompt](https://github.com/liquidprompt/liquidprompt)
- [lp-jolly](https://nojhan.net/git/nojhan/lp-jolly)
