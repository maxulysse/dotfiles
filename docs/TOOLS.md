# Other tools

Install when needed.

## Python

- [Miniconda](https://www.anaconda.com/docs/getting-started/miniconda/install/linux-install)
- [pixi](https://pixi.prefix.dev/latest/installation/)
- [uv](https://docs.astral.sh/uv/getting-started/installation/)

## Node

- [nvm](https://github.com/nvm-sh/nvm#installing-and-updating), then `nvm install --lts`

## Rust and rtk

- [rustup](https://rustup.rs/)
- [rtk](https://www.rtk-ai.app/docs/getting-started/installation/), then `rtk init -g` to hook it into Claude Code

  ```bash
  cargo install --git https://github.com/rtk-ai/rtk
  ```

  The `rtk` crate on crates.io is another project.

## Editors and AI tools

- [VS Code](https://code.visualstudio.com/docs/setup/linux)
- [Claude Code](https://code.claude.com/docs/en/setup): `curl -fsSL https://claude.ai/install.sh | bash`
- [opencode](https://opencode.ai/): `curl -fsSL https://opencode.ai/install | bash`
- `pipx install headroom-ai`

## Containers

```bash
sudo add-apt-repository ppa:apptainer/ppa
sudo apt install apptainer
```

## Pipeline extras

- [nf-metro](https://github.com/seqeralabs/nf-metro): `pipx install nf-metro`

## Cloud

- [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)

## Desktop apps

```bash
sudo apt install inkscape calibre deluge
```
