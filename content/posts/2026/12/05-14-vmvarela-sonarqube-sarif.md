---
title: SonarQube to GitHub Security Tab (SARIF)
date: 2026-12-05 14:21:37 +00:00
tags:
  - vmvarela
  - GitHub Actions
draft: false
repo: https://github.com/vmvarela/sonarqube-sarif
marketplace: https://github.com/marketplace/actions/sonarqube-to-github-security-tab-sarif
version: v2.0.0
dependentsNumber: "4"
actionType: Node
nodeVersion: 24
actionSummary: |
  The SonarQube-to-GitHub-Security-Tab action analyzes code using SonarQube and converts its issues into SARIF format, which can be uploaded to GitHub's CodeQL-action. It supports various editions of SonarQube and provides features like creating PR annotations and summary comments, making it a valuable tool for integrating SonarQube results directly into the GitHub workflow.
---


Version updated for **https://github.com/vmvarela/sonarqube-sarif** to version **v2.0.0**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sonarqube-to-github-security-tab-sarif) to find the latest changes.

## Action Summary

The SonarQube-to-GitHub-Security-Tab action analyzes code using SonarQube and converts its issues into SARIF format, which can be uploaded to GitHub's CodeQL-action. It supports various editions of SonarQube and provides features like creating PR annotations and summary comments, making it a valuable tool for integrating SonarQube results directly into the GitHub workflow.

## What's Changed

## 💥 Breaking Changes

- **Impacts and software qualities (#104).** SARIF levels, severity filters and stats now come from SonarQube impacts and software qualities. `min-severity` and `fail-on-severity` use `INFO`, `LOW`, `MEDIUM`, `HIGH`, `BLOCKER`; legacy `CRITICAL`, `MAJOR` and `MINOR` are accepted as aliases. New outputs `high-count`, `medium-count`, `low-count`, `reliability-count`, `security-count` and `maintainability-count` replace `critical-count`, `major-count`, `minor-count`, `bugs-count`, `vulnerabilities-count` and `code-smells-count`.
- **SonarQube Server 2026.4 or newer is required.** Older servers are no longer supported. Legacy hotspots that were not migrated are exported only with `include-hotspots: true`.

## 🚀 Features

- **Security Hotspots are opt-in on the impacts model (#106).** `include-hotspots: true` fetches `/api/hotspots/search`, maps the hotspot probability to a SECURITY impact and exports it with the correct `security-severity`; `hotspots-count` reports them. The endpoint is deprecated but still supported until it is removed; the action warns and continues on HTTP 403.
- **Rule descriptions restored (#100).** Uses `descriptionSections` now that `htmlDesc` is gone, so rule help text is no longer empty on modern SonarQube.

## 🧰 Maintenance

- **Impacts data layer (#102).** Issue and rule payloads carry impacts and clean-code fields.

**Full Changelog**: https://github.com/vmvarela/sonarqube-sarif/compare/v1.3.1...v2.0.0

