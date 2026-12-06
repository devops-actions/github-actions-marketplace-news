---
title: Nivoryn AI Agent Security Scan
date: 2026-12-06 14:54:28 +00:00
tags:
  - nivoryn
  - GitHub Actions
draft: false
repo: https://github.com/nivoryn/nivoryn-scanner
marketplace: https://github.com/marketplace/actions/nivoryn-ai-agent-security-scan
version: v0.1.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `nivoryn` GitHub Action scans AI agent configurations to identify and report risky permissions, such as unrestricted shell access or bypassed approvals. It runs locally without any telemetry or network requests and never executes anything found in the configuration files. The action supports multiple output formats including JSON, SARIF for GitHub Code Scanning, and PDF for rendering an HTML report. It also includes options to scan user-level configurations and set a failure threshold for high-risk findings.
---


Version updated for **https://github.com/nivoryn/nivoryn-scanner** to version **v0.1.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nivoryn-ai-agent-security-scan) to find the latest changes.

## Action Summary

The `nivoryn` GitHub Action scans AI agent configurations to identify and report risky permissions, such as unrestricted shell access or bypassed approvals. It runs locally without any telemetry or network requests and never executes anything found in the configuration files. The action supports multiple output formats including JSON, SARIF for GitHub Code Scanning, and PDF for rendering an HTML report. It also includes options to scan user-level configurations and set a failure threshold for high-risk findings.

## What's Changed

- **SARIF output.** `--format sarif` (also in `nivoryn report`) writes SARIF 2.1.0 for GitHub code
  scanning and other SARIF tools: every rule with its risk, fix and documentation link, one result
  per finding in a project file, stable fingerprints so GitHub tracks a finding across runs, and
  `security-severity` so GitHub ranks them. Findings in user-level files are counted in a
  notification instead of being uploaded. Validated against the OASIS SARIF 2.1.0 schema.
- **GitHub Action:** `actions/setup-node` is pinned by commit SHA (v4.4.0), and the action runs
  `nivoryn@0.1.3` by default.
