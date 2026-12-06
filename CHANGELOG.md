# Changelog

All notable changes to Ubton OS are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses
semantic versioning.

## [1.0.0] — 2026-12-06 — “Feather”

First release.

### Added

- Ubuntu 24.04 LTS (`noble`) base, amd64, GA kernel 6.8.
- IceWM + tint2 + PCManFM + rofi desktop with LightDM.
- Ubton theme, wallpapers, icons, Plymouth theme and GRUB theme.
- Firefox from Mozilla’s APT repository with enterprise policies,
  low-memory preferences, DuckDuckGo as the default search engine and a
  pinned uBlock Origin 1.77.4.
- Calamares installer with Ubton branding and a live-session guard.
- `ubton-base-files`, `ubton-tweaks`, `ubton-meta`, `ubton-live-meta`.
- zram swap, earlyoom, tuned sysctls, BFQ for HDDs, capped journal and
  coredumps, unattended security upgrades.
- Boot self-test (`ubton.selftest=1`) and a QEMU test harness.
- Hybrid BIOS/UEFI ISO built with GRUB.

### Removed

- snapd, apport, whoopsie, popularity-contest, ubuntu-report, systemd-oomd.

### Known limitations

- Secure Boot signing is not available in 1.0; Secure Boot must be disabled.
- amd64 only.
- No delta updates; a new ISO or the component repositories are the update
  path for Ubton packages.
