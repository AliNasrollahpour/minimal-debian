# Minimal Debian

A terminal-first Debian 13 (Trixie) live system for AMD64 PCs.

- AMD64 only; hybrid BIOS/UEFI boot
- Text console only; no desktop environment, X11, or Wayland
- systemd, GRUB, login prompt, Zsh
- Neovim, tmux, Git, C/C++ toolchains, debugging and networking utilities
- QEMU/KVM-oriented tools: QEMU x86 system emulator, QEMU disk utilities, OVMF and SeaBIOS firmware
- Disk and filesystem inspection: Binwalk, Sleuth Kit, TestDisk, Foremost, GNU ddrescue, disktype, gdisk, Parted, LVM, cryptsetup and filesystem utilities
- Carbonyl terminal browser (experimental; see security note)

## Download

Download the ISO and its SHA-256 checksum from [GitHub Releases](https://github.com/AliNasrollahpour/minimal-debian/releases).

## Included tools

The image includes:

- **Virtualization:** `qemu-system-x86`, `qemu-utils`, OVMF and SeaBIOS. These provide x86 emulation and disk-image utilities; hardware acceleration depends on the host.
- **Firmware and image analysis:** Binwalk, file, xorriso, squashfs-tools, 7-Zip and hex editors/utilities.
- **Disk recovery and forensics:** Sleuth Kit, TestDisk, Foremost, GNU ddrescue and disktype.
- **Partitioning and filesystems:** gdisk, Parted, LVM2, cryptsetup, Btrfs, XFS, ext, NTFS and FAT utilities.
- **Development and diagnostics:** GCC, Clang, GDB, LLDB, strace, ltrace, lsof, tcpdump and nmap.

## Validation

Every CI build checks the ISO structure, verifies its SHA-256 checksum, and boots it in QEMU until a serial login prompt appears. The serial console is enabled in addition to the normal text console to support headless testing and virtual machines.

## Security note

Carbonyl embeds Chromium. Do not assume its engine is current or safe for sensitive browsing. This image is experimental, not a hardened daily-use distribution. Forensic and disk-recovery tools can modify disks if used with write operations; work on copies and use read-only options when examining unknown media.

## Local build

On Debian 13 AMD64:

```sh
sudo apt update
sudo apt install live-build debootstrap squashfs-tools xorriso grub-pc-bin grub-efi-amd64-bin mtools dosfstools git curl wget
git clone https://github.com/AliNasrollahpour/minimal-debian.git
cd minimal-debian
sudo ./scripts/build-amd64.sh
```

The ISO and checksum are written to `dist/`.

## License

Project configuration and scripts: MIT. Debian packages and Carbonyl retain their own licenses.
