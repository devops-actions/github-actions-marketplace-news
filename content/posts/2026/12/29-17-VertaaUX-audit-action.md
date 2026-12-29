---
title: VertaaUX Audit
date: 2026-12-29 17:23:03 +00:00
tags:
  - VertaaUX
  - GitHub Actions
draft: false
repo: https://github.com/VertaaUX/audit-action
marketplace: https://github.com/marketplace/actions/vertaaux-audit
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The VertaaUX Audit Action automates UX audits on deployed URLs, providing scores and issue detection, configurable thresholds, PR comments with score trends and issues, regression detection against baseline, and full audit report links. It helps in ensuring web accessibility and usability across deployments.
---


Version updated for **https://github.com/VertaaUX/audit-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vertaaux-audit) to find the latest changes.

## Action Summary

The VertaaUX Audit Action automates UX audits on deployed URLs, providing scores and issue detection, configurable thresholds, PR comments with score trends and issues, regression detection against baseline, and full audit report links. It helps in ensuring web accessibility and usability across deployments.

## What's Changed


### Read this before you upgrade

**The checks work now, so a workflow that was always green can fail.** Versions
1.0.0 to 1.0.4 never read the results of the audit. They reported no score and no
issues, and they passed every completed audit, whatever you had set for
`threshold`, `thresholds`, `fail-on-critical` or `fail-on-regression`.

If a check turns red after the upgrade:

- The error names a score or a number of critical issues: fix the page or change
  your limits. The problem was most likely there before.
- The error starts with "Cannot evaluate": the audit was incomplete. Run the
  workflow again.
- You want the results without a failing check: use report-only mode. Set
  `fail-on-critical: false`, leave out `threshold` and `thresholds`, and keep
  `fail-on-regression`, `finding-comparison` and `update-baseline` off.

**Baseline files from 1.0.x hold no scores.** Run the Action once with
`update-baseline: true` on a trusted branch and commit the file. Until then
`fail-on-regression: true` fails.

**Self-hosted runners need runner version
[2.327.1](https://github.com/actions/runner/releases/tag/v2.327.1) or newer.** The
Action now uses the Node.js 24 runtime. GitHub-hosted runners need no change.

### Added

- `finding-comparison` compares the findings of a pull request with its base
  branch, and can fail only on new critical findings.
- `upload-sarif` writes a SARIF 2.1.0 file for your own tools. The Action does not
  upload it, and GitHub code scanning cannot show these findings yet.
- `comparison-link`, off by default. The page it links to is not available yet.
- Outputs `finding-counts` and `comparison-url`.
- A job summary with the score and the number of findings per severity.
- A note in the log, job summary and pull request comment when your plan hides
  some findings.

### Changed

- The Action runs CLI 0.8.3, a fixed version, in an empty temporary directory. It
  used to run whichever version npm selected, in your checkout. The CLI no longer
  sees a project `.npmrc` or its own settings in `.vertaaux.yml`.
- The workflow's Node.js must be version 20 or newer.
- A partial audit fails the critical check and any score threshold.
- A severity label that the Action does not know fails the critical check.
- A threshold must be a plain number from 0 to 100. Version 1.0.4 read
  `threshold: 70%` as 70 and ignored such a value under `thresholds`.
- Unknown score categories, unknown or malformed settings in `.vertaaux.yml`, a
  missing `config-file` and switches that are not `true` or `false` stop the run.
- `fail_on_critical`, `fail_on_regression` and a top-level `threshold` in
  `.vertaaux.yml` now work when the workflow does not set the same input.
- A failed check no longer updates the baseline, and a baseline that cannot be
  saved fails the run.
- The pull request comment lists each severity in its own section.

### Security

- Stricter handling of files and text that come from a pull request or from the
  audited page. We recommend that everyone on 1.0.x upgrades.
- Updated dependencies.

The inputs and outputs of 1.0.4 keep their names, and the default mode is still
`basic`.


