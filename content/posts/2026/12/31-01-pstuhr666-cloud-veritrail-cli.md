---
title: Veritrail GDPR scan
date: 2026-12-31 01:44:32 +00:00
tags:
  - pstuhr666-cloud
  - GitHub Actions
draft: false
repo: https://github.com/pstuhr666-cloud/veritrail-cli
marketplace: https://github.com/marketplace/actions/veritrail-gdpr-scan
version: v1.1.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Veritrail-cli is an open-source command-line utility designed to scan JavaScript and TypeScript projects for personal data flows and generate a GDPR data map as code. It runs locally on the developer's machine without needing internet access or account credentials, making it suitable for use in CI/CD pipelines. The tool outputs findings as JSON, SARIF format, and supports various options like specifying failure levels and upload capabilities to a Veritrail project. It provides a user-friendly interface for checking changes since the last commit and includes features for determining the determinism of scans and answering common questions about privacy scanning practices.
---


Version updated for **https://github.com/pstuhr666-cloud/veritrail-cli** to version **v1.1.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/veritrail-gdpr-scan) to find the latest changes.

## Action Summary

Veritrail-cli is an open-source command-line utility designed to scan JavaScript and TypeScript projects for personal data flows and generate a GDPR data map as code. It runs locally on the developer's machine without needing internet access or account credentials, making it suitable for use in CI/CD pipelines. The tool outputs findings as JSON, SARIF format, and supports various options like specifying failure levels and upload capabilities to a Veritrail project. It provides a user-friendly interface for checking changes since the last commit and includes features for determining the determinism of scans and answering common questions about privacy scanning practices.

## What's Changed

Scan your code for personal data flows, risky patterns and non-EU vendors – findings land in the Security tab (SARIF).

```yaml
# .github/workflows/veritrail.yml
on: [pull_request]
permissions:
  contents: read
  security-events: write
jobs:
  scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: pstuhr666-cloud/veritrail-cli@v1.1.1
```

The scan runs on the runner; no code leaves it. Optional: `project` + `token` upload only the findings and the data map to app.veritrail.eu.

**Since 1.0.0**
- 1.1.1: fewer false alarms in logs and Supabase policies
- Rule texts more precise about breaches, legal basis and retention
- 1.1.0: scan, check and upload say what was not read

Docs: https://veritrail.eu/docs/quickstart/?utm_source=github-marketplace · Technical documentation, not legal advice.
