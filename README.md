[![works badge](https://cdn.rawgit.com/nikku/works-on-my-machine/v0.2.0/badge.svg)](https://github.com/nikku/works-on-my-machine)

# dotfiles

Shell configuration and guide to set up a new computer (Linux Mint).

## Install the dotfiles

```bash
git clone git@github.com:maxulysse/dotfiles.git ~/workspace/dotfiles
~/workspace/dotfiles/install.sh
```

`install.sh` symlinks `.alias`, `.bashrc`, `.exports`, `.functions` and `.zshrc` into `~`.
A file already in `~` is kept as `<file>.bak`.

Private aliases and functions (`~/.alias.private`, `~/.functions.private`) and secrets (`~/.secrets`) are not in this repo; they are sourced when present.

## Set up a new computer

### OS

- Download the ISO from [linuxmint.com](https://www.linuxmint.com/)
- Create a [bootable USB](https://linuxmint-installation-guide.readthedocs.io/en/latest/burn.html) and install

### Base tools and zsh

```bash
sudo apt install git build-essential zsh pipx
chsh -s "$(which zsh)"
git clone https://github.com/zsh-users/antigen.git ~/.local/share/antigen
git clone https://github.com/liquidprompt/liquidprompt.git ~/.local/share/liquidprompt
git clone https://nojhan.net/git/nojhan/lp-jolly.git ~/.local/share/lp-jolly
```

### GitHub

- Install the [GitHub CLI](https://github.com/cli/cli/blob/trunk/docs/install_linux.md), then `gh auth login`
- [Generate an SSH key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent) with a passphrase; the GNOME keyring unlocks it at login
- [Add it to GitHub](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)

### Docker

- Install [Docker Engine](https://docs.docker.com/engine/install/ubuntu/) (Mint 22 is based on Ubuntu 24.04 `noble`), then `sudo usermod -aG docker "$USER"` and reboot
- Keep registry logins in the GNOME keyring:

  ```bash
  sudo apt install golang-docker-credential-helpers
  ```

  Add `"credsStore": "secretservice"` to `~/.docker/config.json`, then `docker login`.

### Apptainer

```bash
sudo add-apt-repository ppa:apptainer/ppa
sudo apt install apptainer
```

### Java, Nextflow, nf-test, nf-core

```bash
curl -s https://get.sdkman.io | bash
sdk install java 21.0.11-amzn
curl -s https://get.nextflow.io | bash && mv nextflow ~/.local/bin/
curl -fsSL https://get.nf-test.com | bash && mv nf-test ~/.local/bin/
pipx install nf-core prek
```

### Python, Node, Rust

- [Miniconda](https://www.anaconda.com/docs/getting-started/miniconda/install), [pixi](https://pixi.sh/), [uv](https://docs.astral.sh/uv/getting-started/installation/)
- [nvm](https://github.com/nvm-sh/nvm#installing-and-updating), then `nvm install --lts`
- [rustup](https://rustup.rs/), then `cargo install --git https://github.com/rtk-ai/rtk`

### Editors and AI tools

- [VS Code](https://code.visualstudio.com/docs/setup/linux)
- [Claude Code](https://docs.claude.com/en/docs/claude-code/setup): `curl -fsSL https://claude.ai/install.sh | bash`
- [opencode](https://opencode.ai/): `curl -fsSL https://opencode.ai/install | bash`
- `pipx install headroom-ai`

### Cloud

- [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)

### Other programs

```bash
sudo apt install inkscape calibre deluge
```

## Credits

- [oh-my-zsh](https://github.com/ohmyzsh/ohmyzsh)
- [antigen](https://github.com/zsh-users/antigen)
- [liquidprompt](https://github.com/liquidprompt/liquidprompt)
- [lp-jolly](https://nojhan.net/git/nojhan/lp-jolly)
