# Other tools

Install when needed.

## Python

- [Miniconda](https://www.anaconda.com/docs/getting-started/miniconda/install/linux-install)
- [pixi](https://pixi.prefix.dev/latest/installation/)
- [uv](https://docs.astral.sh/uv/getting-started/installation/)

## Node

- [nvm](https://github.com/nvm-sh/nvm#installing-and-updating), then `nvm install --lts`

## Rust

- [rustup](https://rustup.rs/)

## GitHub

- [contributor-graphs](https://github.com/ewels/contributor-graphs) (needs Rust): `cargo install contributor-graphs`

## Editors and AI tools

- [VS Code](https://code.visualstudio.com/docs/setup/linux)
- [Claude Code](https://code.claude.com/docs/en/setup): `curl -fsSL https://claude.ai/install.sh | bash`
- [skills](https://github.com/maxulysse/skills), my Claude Code skills: clone to `~/workspace/skills` and link them as its README shows
- [Claude Desktop](https://claude.com/download)
- [opencode](https://opencode.ai/): `curl -fsSL https://opencode.ai/install | bash`
- [GitHub Copilot CLI](https://docs.github.com/en/copilot/how-tos/copilot-cli/set-up-copilot-cli/install-copilot-cli): `curl -fsSL https://gh.io/copilot-install | bash`
- [Mistral Vibe](https://github.com/mistralai/mistral-vibe): `uv tool install mistral-vibe`
- [graphify](https://pypi.org/project/graphifyy/), for the `/graphify` Claude skill: `uv tool install graphifyy`
- [rtk](https://www.rtk-ai.app/docs/getting-started/installation/): `curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh`, then `rtk init -g` to hook it into Claude Code

## Containers

```bash
sudo add-apt-repository ppa:apptainer/ppa
sudo apt install apptainer
```

[skopeo](https://github.com/containers/skopeo), for `docker_copy`:

```bash
sudo apt install skopeo
```

skopeo (1.13) ignores Docker's `credsStore`. To reuse a `docker login` kept in the keyring, name the helper per registry in `~/.docker/config.json`:

```json
"credHelpers": {
  "quay.io": "secretservice"
}
```

[Wave CLI](https://github.com/seqeralabs/wave/releases?q=cli-v&expanded=true): download `wave-<version>-linux-x86_64` from the latest `cli-v*` release, then:

```bash
mv wave-*-linux-x86_64 ~/.local/bin/wave && chmod +x ~/.local/bin/wave
```

## Pipeline extras

- [nf-metro](https://github.com/seqeralabs/nf-metro): `pipx install nf-metro`
- Maven, to build nf-test and nf-test plugins: `sudo apt install maven`
- [Seqera Platform CLI](https://github.com/seqeralabs/tower-cli) (`tw`, reads `TOWER_ACCESS_TOKEN` from `~/.secrets`):

  ```bash
  curl -fsSL -o ~/.local/bin/tw https://github.com/seqeralabs/tower-cli/releases/latest/download/tw-linux-x86_64 && chmod +x ~/.local/bin/tw
  ```

## Cloud

- [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)

## Browser and remote access

- [Google Chrome](https://www.google.com/chrome/): the `.deb` adds Google's apt repository
- [Chrome Remote Desktop](https://remotedesktop.google.com/access): `sudo apt install chrome-remote-desktop` (Google's repository)
- SSH server, for the Herdr Android app: `sudo apt install openssh-server && sudo systemctl enable --now ssh`
- [Tailscale](https://tailscale.com/download/linux), to reach this computer from anywhere: `curl -fsSL https://tailscale.com/install.sh | sh && sudo tailscale up`

## Passwords

- [1Password](https://support.1password.com/install-linux/): the `.deb` adds 1Password's apt repository

## Communication

- [Slack](https://slack.com/downloads/linux): the `.deb` adds Slack's apt repository
- [Zoom](https://zoom.us/download?os=linux): `.deb`
- [Discord](https://discord.com/download): `.deb`
- [Beeper](https://www.beeper.com/download): AppImage, kept in `~/App`

## Media and graphics

```bash
sudo apt install inkscape vlc ffmpeg
```

- [GIMP](https://www.gimp.org/downloads/): AppImage, kept in `~/App`
- [ImageMagick](https://imagemagick.org/script/download.php#linux): `magick` binary, kept in `~/App`
- [Spotify](https://www.spotify.com/download/linux/): add Spotify's apt repository as shown there

## Documents and downloads

- [Calibre](https://calibre-ebook.com/download_linux), official installer into `/opt/calibre`:

  ```bash
  sudo -v && wget -nv -O- https://download.calibre-ebook.com/linux-installer.sh | sudo sh /dev/stdin
  ```

- [Deluge](https://deluge-torrent.org/): `sudo apt install deluge`
- [Quarto](https://quarto.org/docs/get-started/): `.deb`
- [PDFsam Visual](https://pdfsam.org/download-pdfsam-visual/): `.deb`
