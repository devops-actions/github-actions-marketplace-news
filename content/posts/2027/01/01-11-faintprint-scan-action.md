---
title: Faintprint scan
date: 2027-01-01 11:00:51 +00:00
tags:
  - faintprint
  - GitHub Actions
draft: false
repo: https://github.com/faintprint/scan-action
marketplace: https://github.com/marketplace/actions/faintprint-scan
version: v1.10.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action installs Faintprint and scans the specified servers for security vulnerabilities. It uses your deploy token to authenticate with Faintprint, reads tool lists, and generates a report. If the job fails due to findings at or above the specified level (`fail-on`), it reports on the findings in the Security tab of GitHub Code Scanning.
---


Version updated for **https://github.com/faintprint/scan-action** to version **v1.10.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/faintprint-scan) to find the latest changes.

## Action Summary

This GitHub Action installs Faintprint and scans the specified servers for security vulnerabilities. It uses your deploy token to authenticate with Faintprint, reads tool lists, and generates a report. If the job fails due to findings at or above the specified level (`fail-on`), it reports on the findings in the Security tab of GitHub Code Scanning.

## What's Changed

Installs Faintprint 0.12.0 by default, which reports text hidden in Unicode's invisible Tags characters: a build that passed before can fail if one of your tool lists holds one (we have not seen one on a real server). It also writes a hidden character in a name out as a visible code in the report. The action itself is unchanged.

