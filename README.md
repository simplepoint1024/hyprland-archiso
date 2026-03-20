# Hyprland Arch ISO

This workspace builds a bootable Arch Linux ISO that installs a Hyprland desktop profile modeled on the current machine, while excluding personal data such as browser profiles, SSH keys, caches, and downloads.

## What is included

- A custom `archiso` profile in `profile/`
- A semi-automatic installer script available inside the live ISO
- Portable Hyprland, Waybar, Wofi, Mako, and Tilda configuration overlays
- System helper scripts in `/usr/local/bin`
- Curated package manifests for the target system

## Build prerequisites

Install `archiso` on the build machine:

```bash
sudo pacman -S archiso
```

## Build the ISO

```bash
cd /path/to/hyprland-archiso
sudo ./scripts/build-iso.sh
```

The ISO will be written to `out/`.

## Install flow

1. Boot the ISO.
2. Wait for the live shell welcome message on `tty1`.
3. Run:

```bash
hyprland-iso-installer
```

The installer will ask for the disk, filesystem, hostname, user, timezone, locale, and whether to include optional packages.

Partitioning modes:

- `simple`: wipes the selected disk and creates a fresh layout automatically
  - UEFI: `EFI + /boot + root`
  - BIOS: `BIOS boot + /boot + root`
- `custom`: interactive multi-system mode
  - choose existing or new `root`
  - choose a dedicated `/boot` partition
  - on UEFI, choose an existing or new EFI System Partition
  - optionally choose a separate `/home`
  - use `none`, `swapfile`, or a dedicated swap partition

The installed system enables GRUB `os-prober` so other operating systems can be detected in multi-system setups.
