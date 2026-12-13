---
title: EU CRA Dependency Risk Report
date: 2026-12-13 15:01:30 +00:00
tags:
  - ryandkyle
  - GitHub Actions
draft: false
repo: https://github.com/ryandkyle/cra-dependency-risk-action
marketplace: https://github.com/marketplace/actions/eu-cra-dependency-risk-report
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the creation of a Dependency Risk Report by analyzing dependencies using the EU CRA Dependency Risk Actor on Apify. It provides insights into known vulnerabilities, actively exploited packages (CISA KEV), likelihood of exploitation (FIRST EPSS), end of life runtime, deprecated packages, and license risks. The report includes a summary showing the results, and the step fails when a package reaches the risk level specified by the user.
---


Version updated for **https://github.com/ryandkyle/cra-dependency-risk-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-cra-dependency-risk-report) to find the latest changes.

## Action Summary

This GitHub Action automates the creation of a Dependency Risk Report by analyzing dependencies using the EU CRA Dependency Risk Actor on Apify. It provides insights into known vulnerabilities, actively exploited packages (CISA KEV), likelihood of exploitation (FIRST EPSS), end of life runtime, deprecated packages, and license risks. The report includes a summary showing the results, and the step fails when a package reaches the risk level specified by the user.

## What's Changed

First release of the EU CRA Dependency Risk Report action.

Check your dependencies on every push or on a schedule. The job summary shows the report, and the step fails when a package reaches the risk level you choose.

What it checks:
- Known vulnerabilities (OSV), including ones actively exploited (CISA KEV) and how likely exploitation is (FIRST EPSS)
- Runtimes and frameworks past end of life (endoflife.date)
- Deprecated packages, license risk and OpenSSF Scorecard (deps.dev)

Features:
- Reads a CycloneDX or SPDX 2.x JSON SBOM, a list of package URLs, or both
- Works with GitHub's own dependency graph SBOM, so there is nothing to install
- Watch mode compares each run with the last one and can fail the step on new alerts
- Outputs risk counts, watch status and a link to the full results
- A per-run charge cap (max-charge-usd, default $5)

It runs the EU CRA Dependency Risk Report Actor on Apify, so it needs an Apify API token stored as a repository secret. Each checked package is charged to that Apify account at the Actor's Store price. See the README for a ready-to-use workflow.
