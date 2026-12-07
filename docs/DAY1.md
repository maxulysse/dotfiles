# Day 1

## OS

- Download the ISO from [linuxmint.com](https://www.linuxmint.com/)
- Create a [bootable USB](https://linuxmint-installation-guide.readthedocs.io/en/latest/burn.html) and install

## Base tools and zsh

```bash
sudo apt install git build-essential zsh pipx jq parallel
chsh -s "$(which zsh)"
git clone https://github.com/zsh-users/antigen.git ~/.local/share/antigen
git clone https://github.com/liquidprompt/liquidprompt.git ~/.local/share/liquidprompt
git clone https://nojhan.net/git/nojhan/lp-jolly.git ~/.local/share/lp-jolly
```

## Terminal

- [Herdr](https://herdr.dev/docs/install/): `curl -fsSL https://herdr.dev/install.sh | sh` installs it to `~/.local/bin`; update with `herdr update`

## GitHub

- Install the [GitHub CLI](https://github.com/cli/cli/blob/trunk/docs/install_linux.md), then `gh auth login`
- [Generate an SSH key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent) with a passphrase; the GNOME keyring unlocks it at login
- [Add it to GitHub](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)

## Dotfiles

See the [README](../README.md#install-the-dotfiles).

## Docker

- Install [Docker Engine](https://docs.docker.com/engine/install/ubuntu/) (Mint 22 is based on Ubuntu 24.04 `noble`), then `sudo usermod -aG docker "$USER"` and reboot
- Keep registry logins in the GNOME keyring:

  ```bash
  sudo apt install golang-docker-credential-helpers
  ```

  Add `"credsStore": "secretservice"` to `~/.docker/config.json`, then `docker login`.

## Java, Nextflow, nf-test, nf-core

```bash
mkdir -p ~/.local/bin
curl -s https://get.sdkman.io | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk install java 21.0.11-amzn
curl -s https://get.nextflow.io | bash && mv nextflow ~/.local/bin/
curl -fsSL https://get.nf-test.com | bash && mv nf-test ~/.local/bin/
pipx install nf-core prek pdiff
```

[mise](https://mise.jdx.dev/getting-started.html) pins tool versions (Nextflow, nf-test, actionlint):

```bash
curl https://mise.run | sh
```
