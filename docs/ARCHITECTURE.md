# Architecture

Ubton OS is a thin layer over Ubuntu 24.04 LTS. It does not fork the
toolchain, the kernel or the package archive. It chooses a smaller set of
packages, replaces the desktop and the browser defaults, and tunes the system
for low memory and rotational disks.

## Boot chain

```
UEFI/BIOS
  └─ GRUB (hybrid ISO, Ubton theme)
      └─ /casper/vmlinuz + /casper/initrd
          └─ casper mounts filesystem.squashfs over an overlayfs
              └─ systemd
                  ├─ Plymouth (Ubton theme)
                  ├─ LightDM → IceWM session (tint2, PCManFM, rofi)
                  └─ ubton-installer → Calamares
```

The installed system drops casper, Calamares and the live metapackage, and
boots the normal Ubuntu kernel + systemd path.

## Components

| Component | Responsibility |
| --- | --- |
| `ubton-build` | debootstrap, package install, hooks, squashfs, ISO |
| `ubton-packages` | `ubton-base-files`, `ubton-tweaks`, `ubton-meta`, `ubton-live-meta` |
| `ubton-desktop` | session, panel, file manager, theme, wallpapers, Plymouth/GRUB themes |
| `ubton-firefox` | enterprise policies, low-memory prefs, uBlock Origin pin |
| `ubton-installer` | Calamares settings and branding, live-session guard |

The build repository never contains the desktop or browser files. Each
component owns its Debian packaging, so it can be built, tested and released
on its own.

## Package graph

```
ubton-live-meta
  ├─ ubton-meta
  │   ├─ ubton-base-files
  │   ├─ ubton-tweaks
  │   ├─ ubton-desktop
  │   ├─ ubton-firefox
  │   └─ ubuntu-minimal, linux-generic, sudo, curl, gnupg
  ├─ ubton-installer (calamares, yad, pkexec)
  ├─ casper
  ├─ plymouth, plymouth-themes
  └─ grub-common, grub2-common, parted, rsync, squashfs-tools
```

`ubton-live-meta` is the only package the ISO marks manual at install time.
The build also marks `ubton-meta` and its core dependencies manual, so the
installer can remove the live metapackage without an autoremove taking the
desktop with it.

## Memory budget

The 1 GB target is reached with layered choices, not one trick:

| Mechanism | Effect |
| --- | --- |
| IceWM + tint2 + PCManFM | ~120–160 MB idle versus ~700 MB for a modern shell |
| zram swap (`zram-generator`) | compressed swap sized to `min(ram/2 + 512, 2048)` MB |
| `vm.swappiness=180`, `page-cluster=0` | prefer compressed swap for cold pages |
| earlyoom | kills a runaway tab before the desktop or Xorg dies |
| Firefox `dom.ipc.processCount=2` | one UI process, two content processes |
| Firefox memory cache 32 MB, disk cache 50 MB | bounded browser memory |
| journald 32 MB, coredumps off | no disk growth from logs or crashes |
| masked snapd/apport/whoopsie/oomd | fewer daemons at boot |

## Disk behaviour

Rotational media get BFQ; flash gets `mq-deadline`. The root filesystem is
mounted `noatime`. `dirty_writeback_centisecs` is raised so small writes do
not spin the disk up every second. `fstrim.timer` is enabled for SSDs.

## Installer flow

Calamares unpacks `/cdrom/casper/filesystem.squashfs`, configures the target,
installs GRUB, then:

1. `packages` removes `ubton-live-meta`, `ubton-installer`, `calamares` and
   `casper` from the target;
2. `shellprocess` runs `/usr/lib/ubton/postinstall`, which purges the rest of
   the live stack, enables LightDM/NetworkManager/earlyoom, sets
   `graphical.target` and the Plymouth theme, and clears the apt cache.

The post-install script lives in `ubton-tweaks`, not in the installer, so
removing the installer package cannot remove the script that finishes the
target.

## What is deliberately not included

- snapd, the Snap Store and snap-transitional packages
- apport, whoopsie, popularity-contest, ubuntu-report
- systemd-oomd (earlyoom is the policy we want)
- a full GNOME/KDE stack
- Secure Boot signing in 1.0
