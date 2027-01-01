---
title: Impalink, SAS impact analysis
date: 2027-01-01 10:57:02 +00:00
tags:
  - k-dalli
  - GitHub Actions
draft: false
repo: https://github.com/k-dalli/impalink
marketplace: https://github.com/marketplace/actions/impalink-sas-impact-analysis
version: v1.8.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Impalink is a GitHub Action designed to automate SAS impact analysis and data lineage by reviewing pull requests for changes in SAS programs. It helps identify affected tables and reports, including critical outputs and lines, providing a link to an HTML report with graphs and detailed information about the changes. Impalink runs on repository runners and uses AI help by default, ensuring that no sensitive code is sent anywhere beyond the review process.
---


Version updated for **https://github.com/k-dalli/impalink** to version **v1.8.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/impalink-sas-impact-analysis) to find the latest changes.

## Action Summary

Impalink is a GitHub Action designed to automate SAS impact analysis and data lineage by reviewing pull requests for changes in SAS programs. It helps identify affected tables and reports, including critical outputs and lines, providing a link to an HTML report with graphs and detailed information about the changes. Impalink runs on repository runners and uses AI help by default, ensuring that no sensitive code is sent anywhere beyond the review process.

## What's Changed

**Clearer comments, fewer missed links, and checks that never pass in silence.**

**More accurate**
- `GROUP BY` and `ORDER BY` by position or alias are followed, and so is the table written by `PROC CONTENTS`.
- When the condition of a `%if` can be read in your code, Impalink follows the branch that runs.
- Files created by `ods` keep their extension: `report.pdf` and `report.xlsx` are two files.

**Easier to read**
- Above five critical outputs, the comment names five and folds the others. The report lists everything.
- In the report, temporary tables are folded and the points to check come first.
- When no SAS code changes, a short comment says so.

**More reliable**
- A program that cannot be read no longer stops the analysis. It is listed under “Points to check”.
- An older run no longer overwrites the comment of a newer commit.
- More passwords, keys and tokens are masked in the comment, in the report and before anything is sent to your AI provider.
- Each version now loads one exact engine image.

**Please note: `fail-on` is stricter.** The check also fails when the impact of part of the change is not evaluated, for example a SAS file left out by your `programs` setting. The message names the places to review. Without `fail-on`, nothing is blocked.

Coverage is still shown as a percentage, with each point to check. Impalink reads your code without running it: a link may be missing.

Documentation in [English](https://github.com/k-dalli/impalink/blob/main/README.md) and [French](https://github.com/k-dalli/impalink/blob/main/README.fr.md).
