---
title: Impalink, SAS impact analysis
date: 2026-12-30 17:06:35 +00:00
tags:
  - k-dalli
  - GitHub Actions
draft: false
repo: https://github.com/k-dalli/impalink
marketplace: https://github.com/marketplace/actions/impalink-sas-impact-analysis
version: v1.6.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Impalink automates the process of analyzing SAS programs to identify impacted tables and outputs in pull requests. It provides a comment with details about which tables are affected and their criticality levels, along with an HTML report for further analysis. The action runs on GitHub Actions and does not send code anywhere unless AI help is enabled. Users can specify patterns to analyze, fail the PR if certain levels of impact are detected, and enable AI assistance for better reporting.
---


Version updated for **https://github.com/k-dalli/impalink** to version **v1.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/impalink-sas-impact-analysis) to find the latest changes.

## Action Summary

Impalink automates the process of analyzing SAS programs to identify impacted tables and outputs in pull requests. It provides a comment with details about which tables are affected and their criticality levels, along with an HTML report for further analysis. The action runs on GitHub Actions and does not send code anywhere unless AI help is enabled. Users can specify patterns to analyze, fail the PR if certain levels of impact are detected, and enable AI assistance for better reporting.

## What's Changed

Impalink reads the SAS programs in your repository and comments on each pull request that changes one: the affected tables and reports, the reason for each link (file and line), and how critical they are.

**What you get**
- A comment with what to revalidate before merging.
- An HTML report with the graph of the change and of the whole repository.
- The coverage as a percentage, and the points to check by hand.
- Everything in English (default) or French (`language: fr`).

**Your code stays on your runner.** Nothing is sent anywhere, unless you turn on AI help with your own key. It is off by default.

**Price**
- Free up to 25 SAS programs per repository.
- Above that: [30-day free trial](https://licences.impalink.com/trial), no card, then US$390 per year and per GitHub organization, plus applicable taxes, up to 500 programs per repository.

**Install:** copy the file from the [English documentation](https://github.com/k-dalli/impalink/blob/main/README.md#install) or the [French documentation](https://github.com/k-dalli/impalink/blob/main/README.fr.md#installer). We recommend `k-dalli/impalink@v1`, which follows compatible updates.

**SAS Viya:** Impalink follows `PROC CASUTIL`, `PROC FEDSQL`, `PROC DS2` and the common CAS actions when table names are written in the code. Flows and notebooks (`.flw`, `.sasnb`) are not read.

**Good to know:** Impalink reads SAS without running it, so a link may be missing. See the [limits](https://impalink.com/#limits). Linux x64 runners only.

Questions: licences@impalink.com, in English or French.
