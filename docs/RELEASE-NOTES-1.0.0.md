# Ubton OS 1.0.0 “Feather”

The first release. A lean Ubuntu 24.04 LTS desktop for machines with 1 GB of
RAM and a spinning disk.

## Download

| File | Size | SHA-256 |
| --- | --- | --- |
| `ubton-1.0.0-amd64.iso` | see release | see `ubton-1.0.0-amd64.iso.sha256` |

Verify before writing to a USB stick:

```sh
sha256sum -c ubton-1.0.0-amd64.iso.sha256
```

## What is in it

- Ubuntu 24.04 LTS (`noble`), GA kernel 6.8, amd64.
- IceWM + tint2 + PCManFM + rofi desktop, LightDM.
- Ubton theme, wallpapers, icons, Plymouth and GRUB themes.
- Mozilla `.deb` Firefox with enterprise policies, low-memory preferences,
  DuckDuckGo default search and a pinned uBlock Origin 1.77.4.
- Calamares installer with Ubton branding.
- zram swap, earlyoom, tuned sysctls, BFQ for HDDs, capped journal and
  coredumps, unattended security upgrades.
- No snapd, apport, whoopsie, popularity-contest, ubuntu-report or
  systemd-oomd.

## Requirements

- 1 GB RAM minimum, 2 GB recommended.
- 8 GB disk minimum, 20 GB recommended.
- x86-64 CPU with SSE2.
- BIOS or UEFI. Secure Boot must be disabled in 1.0.

## Known limitations

- Secure Boot signing is not available yet.
- amd64 only.
- No delta updates. Security fixes come from `unattended-upgrades`; Ubton
  packages are updated with a new release or the component repositories.

## Checksums and verification

The release attaches:

- `ubton-1.0.0-amd64.iso.sha256`
- `ubton-1.0.0-amd64.manifest` — every installed package and version
- `ubton-1.0.0-amd64.build-info` — build inputs and package count
- `ubton-1.0.0-amd64.iso.zsync` — when the build host has `zsyncmake`

## Thanks

Ubuntu, Debian, IceWM, tint2, PCManFM, Calamares, Mozilla, uBlock Origin and
every upstream maintainer whose work this release stands on.
