---
title: VertaaUX Audit
date: 2026-12-30 17:29:19 +00:00
tags:
  - VertaaUX
  - GitHub Actions
draft: false
repo: https://github.com/VertaaUX/audit-action
marketplace: https://github.com/marketplace/actions/vertaaux-audit
version: v1.3.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates UX audits on deployed URLs using VertaaUX, providing usability, clarity, accessibility scores, issue detection, configurable score thresholds, PR comments, and regression detection. It helps maintain high standards of user experience in CI/CD pipelines.
---


Version updated for **https://github.com/VertaaUX/audit-action** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vertaaux-audit) to find the latest changes.

## Action Summary

This GitHub Action automates UX audits on deployed URLs using VertaaUX, providing usability, clarity, accessibility scores, issue detection, configurable score thresholds, PR comments, and regression detection. It helps maintain high standards of user experience in CI/CD pipelines.

## What's Changed

The Action now runs VertaaUX CLI 0.9.0. It can refuse an existing baseline
if the URL or scan mode is ambiguous. A check that used to pass may now
stop before it submits an audit. Your saved file stays intact.

### If the Action refuses your baseline

1. Check the final URL and scan mode on the trusted default branch. Keep
   the path case, trailing slash, query and fragment exactly as intended.
   For example, `/Checkout` and `/checkout` can have different scores.
2. If the workflow targets the wrong page or mode, correct the inputs.
   Use a separate `baseline-file` for each mode on the same URL. Keep all
   workflows that write a shared file on the same Action version.
3. If you cannot confirm an old key or the stored profiles disagree, keep
   the original file and choose a new `baseline-file`. On the trusted
   default branch, run once with `update-baseline: true` and
   `fail-on-regression: false`. For finding comparisons, also set
   `finding-comparison: report`. Leave your other quality checks in place.
4. Review the new file and commit it after the checks pass. Point the
   matching PR workflow at that file, restore your usual gates and remove
   the one-time update. Keep baseline writes off on pull requests. A
   refresh cannot recover an overwritten score.

Older score-only rows without mode information still work when the URL
matches exactly. Verify the mode before refreshing them. Current results
must identify the right page and mode whenever that evidence is present.
A contradictory or incomplete findings list cannot establish a fix. If
the audit response itself is inconsistent, check the target and the
returned report before retrying. Replacing the baseline cannot fix a
bad response.

### Other corrections

The Action preserves characters split across output chunks and handles
trailing whitespace consistently. A slow page getting slower now counts
as a change in severity. The Action also retains the original page address
when only pending keyboard evidence still records it.

