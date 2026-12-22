# Minimal Debian

A minimal, terminal-first Debian 13 (Trixie) live system for AMD64 PCs.

- AMD64 only; BIOS and UEFI target
- Text console only; no desktop environment, X11, or Wayland
- systemd, GRUB, login prompt, Zsh
- Neovim, tmux, Git, development toolchain, networking utilities
- Carbonyl terminal browser (experimental; see security note)
- GitHub Actions builds an ISO and publishes it as a GitHub Release asset

## Download

See [Releases](https://github.com/AliNasrollahpour/minimal-debian/releases). The first successful build will appear there.

## Security note

Carbonyl embeds Chromium. Do not assume its engine is current or safe for sensitive browsing. This image is experimental, not a hardened daily-use distribution.

## Local build

On Debian 13 AMD64:

```sh
sudo apt update
sudo apt install live-build debootstrap squashfs-tools xorriso grub-pc-bin grub-efi-amd64-bin mtools dosfstools git curl wget
 git clone https://github.com/AliNasrollahpour/minimal-debian.git
cd minimal-debian
sudo ./scripts/build-amd64.sh
```

The ISO is written to `dist/`.

## License

Project configuration and scripts: MIT. Debian packages and Carbonyl retain their own licenses.
