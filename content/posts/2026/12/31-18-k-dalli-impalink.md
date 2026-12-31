---
title: Impalink, SAS impact analysis
date: 2026-12-31 18:32:26 +00:00
tags:
  - k-dalli
  - GitHub Actions
draft: false
repo: https://github.com/k-dalli/impalink
marketplace: https://github.com/marketplace/actions/impalink-sas-impact-analysis
version: v1.8.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Impalink is a GitHub Action that automates SAS impact analysis and data lineage for pull requests. It analyzes changes in SAS programs to identify affected tables, outputs, and files, providing actionable feedback such as criticality levels and points of contact. The action runs on GitHub runners and does not send any code outside the repository unless AI help is enabled, which requires a license key. The report includes charts and links to detailed information for further analysis and can be exported as PDFs or CSVs for offline use.
---


Version updated for **https://github.com/k-dalli/impalink** to version **v1.8.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/impalink-sas-impact-analysis) to find the latest changes.

## Action Summary

Impalink is a GitHub Action that automates SAS impact analysis and data lineage for pull requests. It analyzes changes in SAS programs to identify affected tables, outputs, and files, providing actionable feedback such as criticality levels and points of contact. The action runs on GitHub runners and does not send any code outside the repository unless AI help is enabled, which requires a license key. The report includes charts and links to detailed information for further analysis and can be exported as PDFs or CSVs for offline use.

## What's Changed

**Fixes for SAS code that reuses macro names.**

- When a macro is written several times in a program, each call now follows the right version.
- A path such as `'/data/*.dat'` no longer hides the code that follows it.
- `_NONE_` and a few SAS keywords are no longer taken for tables.
- A library name kept in a macro parameter is read correctly in more cases.

Good to know: Impalink reads your code without running it. It can list a link from a branch that a given run does not use.

Documentation in [English](https://github.com/k-dalli/impalink/blob/main/README.md) and [French](https://github.com/k-dalli/impalink/blob/main/README.fr.md).
