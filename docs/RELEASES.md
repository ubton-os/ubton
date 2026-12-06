# Release process

Ubton uses semantic versioning for the product (`MAJOR.MINOR.PATCH`) and
Debian versions for packages (`<product>-1`).

## Version sources

| Place | Value |
| --- | --- |
| `ubton-build/config/build.conf` | `UBTON_VERSION`, `UBTON_CODENAME` |
| Each `debian/changelog` | `1.0.0-1` |
| ISO name | `ubton-<version>-amd64.iso` |

The build passes `--version` to `ubton-packages/scripts/build-debs.sh`, which
rewrites every changelog to the release version before building.

## Cutting a release

1. Update `UBTON_VERSION` and `UBTON_CODENAME` in
   `ubton-build/config/build.conf`.
2. Bump every `debian/changelog` and add release notes.
3. Tag each component: `git tag -s v1.0.0 -m "Ubton OS 1.0.0 Feather"`.
4. Update the submodule pointers in this repository and tag `v1.0.0`.
5. Build on a clean machine:

   ```sh
   make clean
   make build
   make test
   ```

6. Verify:

   ```sh
   sha256sum -c out/ubton-1.0.0-amd64.iso.sha256
   ```

7. Publish a GitHub release with:

   - `ubton-1.0.0-amd64.iso`
   - `ubton-1.0.0-amd64.iso.sha256`
   - `ubton-1.0.0-amd64.iso.zsync` (when `zsyncmake` is available)
   - `ubton-1.0.0-amd64.manifest`
   - `ubton-1.0.0-amd64.build-info`

8. Update `ubton-website` with the new download link and checksum.

## Release checklist

- [ ] `make test` prints `UBTON_SELFTEST_OK`
- [ ] `make test-gui` shows the IceWM desktop and tint2 panel
- [ ] Firefox starts, `about:policies` shows no errors, uBlock Origin is
      enabled
- [ ] A full install completes in QEMU with a blank disk
- [ ] The installed system boots without the ISO
- [ ] `dpkg -l ubton-live-meta casper calamares ubton-installer` shows none
- [ ] `cat /etc/os-release` shows `ID=ubton`
- [ ] Idle memory is recorded in the release notes
- [ ] Checksums and manifest are attached to the release

## Security updates

`unattended-upgrades` applies security updates from the Ubuntu archive and
ESM. There is no separate Ubton update server in 1.0; component packages are
updated by installing a newer release ISO or by adding the component
repository manually.
