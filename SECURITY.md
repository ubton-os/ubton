# Security policy

## Supported versions

| Version | Supported |
| --- | --- |
| 1.0.x | yes |

Only the latest 1.0.x release receives fixes.

## Reporting a vulnerability

Do not open a public issue for a security problem. Use GitHub's private
vulnerability reporting on the affected repository, or email
`jigneshshukla212@gmail.com` with:

- the affected component and version,
- steps to reproduce,
- the impact you believe it has,
- any suggested fix.

You will get an acknowledgement within a few days. Please give us time to
ship a fix before disclosing.

## Scope

In scope:

- the Ubton packages in this organization,
- the build pipeline and ISO,
- the default configuration (Firefox policies, sysctls, permissions),
- the installer.

Out of scope:

- vulnerabilities in upstream Ubuntu or Mozilla packages that are not caused
  by Ubton configuration. Report those upstream.
- the lack of Secure Boot signing in 1.0. This is documented, not a surprise.

## Hardening in 1.0

- no snapd, no remote shell service enabled by default,
- `unattended-upgrades` for security updates,
- Firefox telemetry and studies disabled, tracking protection on,
- core dumps disabled, journal capped,
- the installer runs only from the live session and removes itself from the
  target.
