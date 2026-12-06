# Ubton OS

A lean Ubuntu 24.04 LTS derivative built to stay usable on a 1 GB machine
with a spinning disk. It boots to a complete desktop, runs a tuned Firefox,
and installs to disk with Calamares. No snapd, no telemetry, no sponsored
content.

This repository is the front door and the release coordinator. It pins the
component repositories as submodules, documents the architecture, and builds
the ISO.

```
ubton                 this repository: docs, submodules, release glue
ubton-build           debootstrap + squashfs + hybrid ISO pipeline
ubton-desktop         IceWM/tint2/PCManFM session, branding, artwork
ubton-firefox         Firefox policies, low-memory prefs, uBlock Origin
ubton-installer       Calamares settings, branding, launcher
ubton-packages        identity, low-memory tuning, metapackages
ubton-website         project site
.github               organization profile
```

## Build the ISO

The only host requirement is Docker (plus ~15 GB of free disk and network
access).

```sh
git clone --recurse-submodules https://github.com/ubton-os/ubton.git
cd ubton
make build
```

Output:

```
out/ubton-1.0.0-amd64.iso
out/ubton-1.0.0-amd64.iso.sha256
out/ubton-1.0.0-amd64.manifest
out/ubton-1.0.0-amd64.build-info
```

Boot it in QEMU with the target memory budget:

```sh
make test            # BIOS, 1 GB RAM, serial self-test
make test-gui        # live desktop + screenshot
```

## What makes it small

| Layer | Choice |
| --- | --- |
| Base | Ubuntu 24.04 LTS (`noble`), `ubuntu-minimal`, GA kernel 6.8 |
| Init | systemd, with unused units masked |
| Desktop | IceWM + tint2 + PCManFM + rofi + LightDM |
| Browser | Mozilla `.deb` Firefox, two content processes, 32 MB memory cache |
| Memory | zram swap, earlyoom, tuned sysctls |
| Disk | BFQ on rotational media, noatime, small journal |
| Installer | Calamares, live-only, removed from the target |

The design goal is a desktop that idles well under 300 MB and stays
responsive when a browser tab misbehaves. See
[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the details.

## Support envelope

| Resource | Minimum | Recommended |
| --- | --- | --- |
| RAM | 1 GB | 2 GB+ |
| Disk | 8 GB | 20 GB+ |
| CPU | x86-64, SSE2 | any x86-64 |
| Firmware | BIOS or UEFI | UEFI |
| Secure Boot | disabled in 1.0 | — |

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [Building](docs/BUILDING.md)
- [Release process](docs/RELEASES.md)
- [Contributing](CONTRIBUTING.md)
- [Security policy](SECURITY.md)
- [Privacy](PRIVACY.md)

## Repositories and licensing

Each component keeps its own license. In short: code is MIT, artwork is
CC BY-SA 4.0, and the vendored uBlock Origin extension is GPL-3.0-or-later.
Third-party packages installed from Ubuntu or Mozilla keep their upstream
licenses. The name and logo are covered by [TRADEMARK.md](TRADEMARK.md).

## Status

1.0.0 "Feather" is the first release. It targets amd64 only. There is no
automatic updater beyond `unattended-upgrades` for security fixes, and no
Secure Boot signing yet.
