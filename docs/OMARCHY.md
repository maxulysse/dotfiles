# Omarchy

[Omarchy](https://omarchy.org/) (Arch Linux) equivalents of [Day 1](DAY1.md) and [Other tools](TOOLS.md).
Already on Omarchy: git, base-devel, pipx, jq, gh, Docker, mise, uv, cargo, Chrome, ffmpeg, ImageMagick.
`/etc/skel/.bashrc` loads Omarchy's bash defaults, so `home/.bashrc` works on both systems.
`home/.zshrc` activates mise, so mise tools are on the PATH in zsh too.

## Packages

```bash
omarchy pkg add zsh parallel prek skopeo apptainer pixi vlc deluge-gtk maven inkscape gimp calibre
omarchy pkg aur add rtk quarto-cli-bin pdfsam-bin docker-credential-secretservice-bin
```

Then follow Day 1's [Base tools and zsh](DAY1.md#base-tools-and-zsh), skipping the `apt` line.

`home/.config/pacman/makepkg.conf` stops AUR builds from making `-debug` packages.

`home/.config/omarchy/branding/screensaver.txt` is the screensaver text.

## Omarchy installers

```bash
omarchy install ai herdr
omarchy install ai claude
omarchy install editor vscode
omarchy install service 1password
omarchy install service tailscale
```

Then run `skills_update` to install my [Claude Code skills](https://github.com/maxulysse/skills).

## Services

```bash
sudo systemctl enable --now docker.service sshd.service
sudo usermod -aG docker "$USER"
```

## Not needed

- SDKMAN: Java comes from the system package or `omarchy install dev-env java`
- nvm: node comes from mise (`omarchy install dev-env node`)
- rustup: cargo comes from the system package; `cargo install` puts binaries in `~/.cargo/bin`
- Miniconda: [Miniforge](https://github.com/conda-forge/miniforge) works too; `.exports` loads either
