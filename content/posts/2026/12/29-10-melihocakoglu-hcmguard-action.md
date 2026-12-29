---
title: hcmguard
date: 2026-12-29 10:38:57 +00:00
tags:
  - melihocakoglu
  - GitHub Actions
draft: false
repo: https://github.com/melihocakoglu/hcmguard-action
marketplace: https://github.com/marketplace/actions/hcmguard
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action uses hcmguard, a tool that checks SAP HCM ABAP code for various security and best practices issues, such as unauthorized reads and direct write operations. It scans the ABAP code of an abapGit repository and reports findings as annotations on the changed lines and SARIF files. On pull requests, it also analyzes the changes to determine what new issues they introduce or close existing ones, providing a summary for review purposes.
---


Version updated for **https://github.com/melihocakoglu/hcmguard-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hcmguard) to find the latest changes.

## Action Summary

The GitHub Action uses hcmguard, a tool that checks SAP HCM ABAP code for various security and best practices issues, such as unauthorized reads and direct write operations. It scans the ABAP code of an abapGit repository and reports findings as annotations on the changed lines and SARIF files. On pull requests, it also analyzes the changes to determine what new issues they introduce or close existing ones, providing a summary for review purposes.

## What's Changed

On pull requests the action now also scans the target branch and writes a summary: how many findings the change adds and closes, the new ones with links to their lines, the closed ones by rule and object.

- `summary` (default `true`): job summary page
- `new-only` (default `false`): annotations, SARIF and `fail-on` cover only the findings the change adds
- `comment` (default `false`): the summary as a pull request comment, updated on every push (needs `pull-requests: write`)
- outputs `added` and `closed`

`@v1` points to this release.
