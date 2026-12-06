# Contributing to Ubton OS

Ubton is a small distribution with a narrow goal: a usable Ubuntu desktop on
1 GB of RAM and a spinning disk. Changes that add weight need a measured
reason.

## Before you start

- Read [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) to understand the split
  between the repositories.
- For anything that changes the package set, boot time, or idle memory,
  include numbers. "Feels faster" is not enough.
- Open an issue before a large change so the design can be agreed on first.

## Repository boundaries

| Change | Repository |
| --- | --- |
| Boot/ISO pipeline, hooks, package lists | `ubton-build` |
| Session, panel, theme, artwork, scripts | `ubton-desktop` |
| Firefox policy, prefs, extension pin | `ubton-firefox` |
| Calamares settings and branding | `ubton-installer` |
| Identity, tuning, metapackages | `ubton-packages` |
| Docs, submodule pins, release notes | `ubton` |

Do not copy desktop files into the build repository. Each component owns its
packaging.

## Style

- Shell: `#!/bin/sh` where POSIX is enough, `#!/usr/bin/env bash` otherwise.
  `set -eu` (or `set -Eeuo pipefail`) at the top. Pass `shellcheck`.
- Debian packaging: `debhelper-compat (= 13)`, `Rules-Requires-Root: no`,
  `3.0 (quilt)` source format.
- Python: standard library only unless a tool is clearly worth the
  dependency.
- Commit messages: imperative subject under 72 characters, body explains
  why.

## Checks

Run the checks for the repository you changed:

```sh
make check          # ubton-desktop, ubton-firefox, ubton-installer
make lint           # ubton-packages
shellcheck <files>  # any shell change
```

Then build the affected package:

```sh
dpkg-buildpackage -b -us -uc
```

and, for anything that affects the image:

```sh
./ubton-build/build.sh all
./ubton-build/build.sh test
```

## Identity

Commit as a real name and address. Do not add `Co-authored-by` trailers for
tools or assistants.

## License

By contributing you agree that your code is licensed MIT and your artwork is
licensed CC BY-SA 4.0, matching the component you change.
