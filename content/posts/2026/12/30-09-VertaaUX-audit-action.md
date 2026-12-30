---
title: VertaaUX Audit
date: 2026-12-30 09:34:02 +00:00
tags:
  - VertaaUX
  - GitHub Actions
draft: false
repo: https://github.com/VertaaUX/audit-action
marketplace: https://github.com/marketplace/actions/vertaaux-audit
version: v1.2.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action runs UX audits on your deployed URLs and provides usability, clarity, accessibility scores, issue detection with severity levels, configurable pass/fail thresholds, PR comments with score trends and issues, regression detection against baseline, and full audit report links. It automates the process of identifying and addressing UX issues in a CI/CD pipeline.
---


Version updated for **https://github.com/VertaaUX/audit-action** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vertaaux-audit) to find the latest changes.

## Action Summary

This GitHub Action runs UX audits on your deployed URLs and provides usability, clarity, accessibility scores, issue detection with severity levels, configurable pass/fail thresholds, PR comments with score trends and issues, regression detection against baseline, and full audit report links. It automates the process of identifying and addressing UX issues in a CI/CD pipeline.

## What's Changed


### Read this before you upgrade

**Refresh your score baseline once.** On 29 December 2026 our scan engine moved to
major version 5. It finds more accessibility problems, so many accessibility scores
are lower than before. Scores from different engine majors cannot be compared:

- The Action now skips that comparison and says so, instead of reporting a
  regression that did not happen.
- With `fail-on-regression: true` the check fails until you refresh the baseline.

To refresh it, run the Action once on your default branch, with a push or a manual
run and `update-baseline: true`. Review the file, commit it and remove the input.

**If your baseline holds keyboard traps that you cannot find on the page, make a new
file.** Until 30 December our scans could report a keyboard trap where there was none.
A refresh does not always remove it: when the keyboard check stops early, the Action
keeps older keyboard findings that it did not reach. This applies to baselines with
saved findings (`finding-comparison`).

1. Keep the old file. Run the Action with a different `baseline-file` and
   `update-baseline: true`.
2. Compare the two files. For each keyboard finding that is missing in the new one,
   go to that control on the page with Tab and check that you can leave it. Add a
   real problem back.
3. The new file holds only the pages that you audited. Copy the other pages over from
   the old file, then switch to the new one.

**Minimum scores still apply.** If `threshold` or `thresholds` fails after the
engine change, look at the new findings before you lower the limit.

**Audit the final address.** If the page redirects to another path, such as `/` to
`/en`, the Action stops before it checks or compares anything. Before, a redirect
to a login page could look like a fix. A run with all checks, comparisons and updates
off keeps the raw result and shows a warning. Redirects to HTTPS, to or from `www`, and to
a trailing slash are fine.

### Added

- `finding-counts` can have `notChecked`. On long or slow pages the keyboard check can
  stop early. Keyboard traps and focus order problems that it may have missed are now
  listed as not checked, not as resolved. The field is there only when at least one
  finding is affected.
- `baseline-comparison` has `skippedReason` when the scores cannot be compared.

### Changed

- `comment_on_pr: false` in `.vertaaux.yml` now works when the workflow does not set
  `comment-on-pr`.
- A baseline stores the engine version of each page. An automatic update on the main
  branch cannot replace scores from a different engine major.
- A baseline update after a keyboard check that stopped early keeps the older
  keyboard findings that it did not reach.

The Action still runs CLI 0.8.3. No input or output was removed.


