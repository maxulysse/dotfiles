# Omarchy

[Omarchy](https://omarchy.org/) (Arch Linux) equivalents of [Day 1](DAY1.md) and [Other tools](TOOLS.md).
Already on Omarchy: git, base-devel, zsh, pipx, jq, gh, Docker, mise, uv, cargo, Chrome, ffmpeg, ImageMagick.
`/etc/skel/.bashrc` loads Omarchy's bash defaults, so `home/.bashrc` works on both systems.
`home/.zshrc` activates mise, so mise tools are on the PATH in zsh too.
Then follow Day 1's [Base tools and zsh](DAY1.md#base-tools-and-zsh), skipping the `apt` line.

## Packages

```bash
omarchy pkg add parallel prek skopeo apptainer pixi vlc deluge-gtk maven inkscape gimp calibre
omarchy pkg aur add rtk quarto-cli-bin pdfsam-bin docker-credential-secretservice-bin
```

`home/.config/pacman/makepkg.conf` stops AUR builds from making `-debug` packages.

## Omarchy installers

```bash
omarchy install ai herdr
omarchy install ai claude
omarchy install editor vscode
omarchy install service 1password
omarchy install service tailscale
```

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
