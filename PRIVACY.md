# Privacy

Ubton OS does not include telemetry, usage reporting, or a first-party
account. The default configuration is chosen to keep the machine quiet.

## What is disabled

- Firefox telemetry, crash reporting, studies, sponsored new-tab content,
  Pocket and QuickSuggest.
- Ubuntu's apport and whoopsie crash reporting (the packages are removed).
- `ubuntu-report` and `popularity-contest` (removed).
- snapd and the Snap Store (not installed).

## What still talks to the network

- **Ubuntu and Mozilla package repositories** for security updates and
  package installs.
- **DuckDuckGo** as the Firefox default search engine, when you search.
- **Firefox's own update and blocklist services**, unless you disable them.
- **NTP** through `systemd-timesyncd`.
- Any site you visit.

uBlock Origin is installed and enabled; its filter lists update from the
usual uBlock Origin sources.

## What we collect

Nothing. The project has no analytics on the website and no telemetry in the
operating system.

## Contact

Questions about this policy: `jigneshshukla212@gmail.com`.
