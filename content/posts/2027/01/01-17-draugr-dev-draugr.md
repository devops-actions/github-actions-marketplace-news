---
title: Draugr Security Scan
date: 2027-01-01 17:48:33 +00:00
tags:
  - draugr-dev
  - GitHub Actions
draft: false
repo: https://github.com/draugr-dev/draugr
marketplace: https://github.com/marketplace/actions/draugr-security-scan
version: v0.211.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Draugr is a tool that automates the scanning of various security tools (SAST, SCA, secrets, IaC, and containers) across different repositories and provides a consolidated report with the most critical findings ranked by their impact on the application's security. It helps teams prioritize their remediation efforts efficiently.
---


Version updated for **https://github.com/draugr-dev/draugr** to version **v0.211.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/draugr-security-scan) to find the latest changes.

## Action Summary

Draugr is a tool that automates the scanning of various security tools (SAST, SCA, secrets, IaC, and containers) across different repositories and provides a consolidated report with the most critical findings ranked by their impact on the application's security. It helps teams prioritize their remediation efforts efficiently.

## What's Changed


### Changed

- **A publisher's `minPriority` no longer narrows the files `-o` writes.** `results.sarif` and `report.json` hold every finding, so a pull-request diff and its gate see a new finding below the band. To narrow the files, pass `--artifact-min-priority`. To narrow the Action's upload, set `code-scanning-min-priority` (https://github.com/draugr-dev/draugr/issues/2954).

### Fixed

- **`minPriority` on a `github` publisher's report now narrows its upload, and `minPriority` or a `template` now changes a comment publisher's comment.** If your descriptor already sets a band for `github`, the next upload from the default branch resolves the alerts below it (https://github.com/draugr-dev/draugr/issues/2954).

- **A run whose findings are all below `--min-priority`, or a publisher's `minPriority`, no longer says `No findings`.** The console, HTML, markdown, JUnit and pull-request comments say how many are hidden and at which band, and `--view actions` says it too (https://github.com/draugr-dev/draugr/issues/2984).

- **`--report vex` names a vulnerability once, by its own id.** A finding from Grype was published as `CVE-2020-14343-pyyaml`, which no consumer matches, beside a statement for the CVE. Both are now one statement, with the least favorable status. Regenerate a VEX document you have shared.

### Security

- **An exclusion with `paths` no longer sets aside the same package flaw in other files, where a gate could pass it.** Affected: 0.103.0 to 0.210.0, with `paths` in `config.exclude` or `.trivyignore.yaml`. Scan `main` again and read the findings in files your `paths` do not name. To exclude one on purpose, add its file.
- **The gate on new findings no longer passes a flaw that a change adds at a higher rank than the copy in `base`.** Affected: 0.188.0 to 0.210.0, `draugr diff` and `draugr scan --base`. Look in past diffs for findings listed as raised, or run `draugr diff` again on saved results, and fix those still on `main`.



