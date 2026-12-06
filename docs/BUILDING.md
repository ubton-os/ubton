# Building

## Host requirements

- Linux with Docker 24+ (the default build runs in a pinned Ubuntu 24.04
  container)
- 4 GB RAM (8 GB recommended)
- 15 GB free disk
- Network access to `archive.ubuntu.com`, `packages.mozilla.org` and GitHub

For a host build without Docker (Debian/Ubuntu only): `debootstrap`,
`mksquashfs`, `xorriso`, `grub-mkrescue`, `grub-pc-bin`, `grub-efi-amd64-bin`,
`mtools`, `dosfstools`, `dpkg-dev`, `debhelper`, `fakeroot`, `zsync`.

## Build the ISO

```sh
git clone --recurse-submodules https://github.com/ubton-os/ubton.git
cd ubton
make build
```

`make build` runs `ubton-build/build.sh`, which:

1. builds the container image;
2. builds every `.deb` from `ubton-packages`, `ubton-desktop`,
   `ubton-firefox` and `ubton-installer`;
3. creates a local apt repository;
4. debootstraps Ubuntu `noble` and installs the curated package set;
5. runs the chroot hooks (identity, desktop, low-memory, Firefox, installer,
   cleanup, initramfs, verification);
6. creates the squashfs and the hybrid BIOS/UEFI ISO.

## Partial builds

```sh
./ubton-build/build.sh packages   # packages only
./ubton-build/build.sh rootfs     # root filesystem only
./ubton-build/build.sh iso        # ISO from an existing rootfs
./ubton-build/build.sh shell      # shell inside the built rootfs
```

## Configuration

All defaults are in `ubton-build/config/build.conf` and can be overridden:

```sh
UBUNTU_MIRROR=http://azure.archive.ubuntu.com/ubuntu ./ubton-build/build.sh
UBTON_SQUASHFS_LEVEL=19 ./ubton-build/build.sh
UBTON_NO_DOCKER=1 sudo -E ./ubton-build/build.sh
```

## Testing

```sh
./ubton-build/build.sh test       # BIOS, 1 GB RAM, serial self-test
./ubton-build/build.sh test-gui   # live desktop, screenshot over VNC
```

The serial self-test boots with `ubton.selftest=1` and prints
`UBTON_SELFTEST_OK` when the identity, the required commands, the Firefox
policy, the uBlock XPI, the session entry, the Plymouth theme and the absence
of snapd all check out.

## Verifying a release

```sh
sha256sum -c ubton-1.0.0-amd64.iso.sha256
./ubton-build/scripts/verify-iso.sh out/ubton-1.0.0-amd64.iso
```

The build also writes a package manifest and a file list next to the ISO.

## Reproducibility

The layout and the package set are deterministic; the bytes are not.
Package versions come from the Ubuntu archive and the Mozilla repository at
build time. The manifest records exactly what went in, so two builds can be
diffed meaningfully.
