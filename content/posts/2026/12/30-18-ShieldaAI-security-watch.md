---
title: Shielda Security Watch SBOM
date: 2026-12-30 18:54:11 +00:00
tags:
  - ShieldaAI
  - GitHub Actions
draft: false
repo: https://github.com/ShieldaAI/security-watch
marketplace: https://github.com/marketplace/actions/shielda-security-watch-sbom
version: v1.7.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Security Watch automates monitoring security vulnerabilities across various platforms, including npm packages, OSV advisories, and news articles. It helps identify affected systems, owners, and provides notes to facilitate remediation efforts. The tool checks new vulnerabilities and news against a list of systems stored on a local machine, sending alerts in real-time for critical issues.
---


Version updated for **https://github.com/ShieldaAI/security-watch** to version **v1.7.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shielda-security-watch-sbom) to find the latest changes.

## Action Summary

Security Watch automates monitoring security vulnerabilities across various platforms, including npm packages, OSV advisories, and news articles. It helps identify affected systems, owners, and provides notes to facilitate remediation efforts. The tool checks new vulnerabilities and news against a list of systems stored on a local machine, sending alerts in real-time for critical issues.

## What's Changed


Tells you when a skill, plugin, MCP server, hook or editor extension of your coding agents changes, and can write a status page. Both are off by default; nothing changes for existing configurations, and the database schema stays at 8. To be published under the default `latest` tag; the GitHub Action is used as `uses: ShieldaAI/security-watch@v1.7.0`, the image is `ghcr.io/shieldaai/security-watch:1.7.0`.

### Added

- **`security-watch agents`** lists the skills, commands, sub-agents, plugins, MCP servers, hooks and extensions that Claude Code, Codex, Cursor and VS Code load on this machine, what they start or may run without asking, and which packages are not pinned. It checks those packages for known vulnerabilities and the extensions against OSV's malware list. It reads files, runs nothing, needs no configuration and stores nothing.
- **`agent_tools`** in the configuration (or `init --agent-tools`) makes the monitor record these tools on its first scan and alert when one is added or changed. `security-watch agents approve ID` accepts exactly the state an alert described, and every approval is reported. Values of arguments, variables and headers are never shown or stored. See [agent tools](docs/agent-tools.md), including what it cannot see.
- **`status_page.file`** rewrites one self-contained HTML file after every scan, and `security-watch page --output FILE` writes it once. The page warns by itself when the monitor has stopped updating it. Keep it behind a login. See [status page](docs/status-page.md).
- The npm package exports the new finding category `agent_tool`. Code that handles every value of `Category` has one more to handle; findings have it only when `agent_tools` is configured.


## Also in this release: 1.6.1, not published on its own

A first scan (a new database, and every `scan --dry-run`) takes seconds instead of up to half an hour, and a single passing cve.now failure no longer makes it degraded. Nothing changes for existing configurations, and the database schema stays at 8. To be published under the default `latest` tag; the GitHub Action is used as `uses: ShieldaAI/security-watch@v1.6.1`, the image is `ghcr.io/shieldaai/security-watch:1.6.1`.

### Fixed

- **A first scan took half an hour on a busy day.** A first scan (a new database, and every `scan --dry-run`, which saves nothing) reads cve.now's list of changes for the last day and then each new record, one request at a time. On 2026-11-30 that day listed about 1,600 new records, most of them after 14:00 UTC, so a dry run took 29 minutes and the daily canary ran out of time. A first scan now reads only the records whose listing row may concern the inventory: the row's title or product names a declared product or keyword, or every word of the name of one of its packages. Records for the inventory's npm packages still come from the package lookups whatever their row says. Checked against the live listing of 2026-11-30: projects of 84 to 363 packages read 12 to 55 records instead of 1,604. The records passed over are remembered (`cve_now:skipped`) and read by later scans, 100 per scan, oldest first, after everything else, so one whose row did not show that it concerns the inventory is still found within hours; one whose request fails is tried three times and then dropped without a report. Scans with a checkpoint read every new record, as before.
- cve.now requests are paced at 100 a minute instead of about 55, under cve.now's documented limit of 120 entry reads a minute, so package lookups and detail reads take about half as long.
- The first-scan notice says how long the scan is expected to take for this inventory (from the number of npm versions to look up) instead of "a few minutes".
- **One failed cve.now request made a scan degraded.** A record request that gets no answer (a dropped connection, a timeout, a server error) is now sent once more at the end of the scan, for up to four records. On a first scan or a dry run, which has no checkpoint to fall back on, one such failure made the whole scan degraded (exit code 2): the scheduled canary of 2026-12-03 ended that way. A refusal (401, 403, 429) is not sent again, and nothing more is sent after a scan was cut short by repeated failures; a record that fails twice is reported and read on the next scan, as before.
- `nodemailer` is updated to 10.6.11, which fixes several address-parsing and content-handling advisories. Security Watch sends only to the addresses in its configuration. Two advisories fixed in version 11 concern service presets and transport URLs, which it does not use.
- `semver` is updated to 7.8.6 for [GHSA-rfgr-cjwv-66j6](https://github.com/advisories/GHSA-rfgr-cjwv-66j6), slow parsing of a crafted version range. Security Watch was not exposed: it checks every part of an advisory's range before `semver` parses it.
- The release's package check installs from a registry, as users do. npm ignores a package's locked dependency list when it installs from a file, so the check failed as soon as a sub-dependency had a newer release.


### Container image

```sh
docker pull ghcr.io/shieldaai/security-watch:1.7.0
gh attestation verify oci://ghcr.io/shieldaai/security-watch:1.7.0 --repo ShieldaAI/security-watch
```

