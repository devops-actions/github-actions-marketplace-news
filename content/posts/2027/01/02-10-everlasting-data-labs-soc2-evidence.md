---
title: "SOC 2 & ISO 27001 SDLC Evidence Collector"
date: 2027-01-02 10:05:32 +00:00
tags:
  - "everlasting-data-labs"
  - GitHub Actions
draft: false
repo: "https://github.com/everlasting-data-labs/soc2-evidence"
marketplace: "https://github.com/marketplace/actions/soc-2-iso-27001-sdlc-evidence-collector"
version: "v0.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The action collects read-only GitHub and Cloudflare security metadata into a snapshot and evaluates 28 deterministic controls from SOC 2 Trust Services Criteria and ISO/IEC 27001:2022 to assess the security of your organization. It outputs reports in JSON, Markdown, CSV, and SARIF formats, with an option to fail on critical issues."
---


Version updated for **https://github.com/everlasting-data-labs/soc2-evidence** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/soc-2-iso-27001-sdlc-evidence-collector) to find the latest changes.

## Action Summary

The action collects read-only GitHub and Cloudflare security metadata into a snapshot and evaluates 28 deterministic controls from SOC 2 Trust Services Criteria and ISO/IEC 27001:2022 to assess the security of your organization. It outputs reports in JSON, Markdown, CSV, and SARIF formats, with an option to fail on critical issues.

## What's Changed

## SOC 2 & ISO/IEC 27001:2022 SDLC Evidence Collector (`v0.1.0`)

Zero-dependency Python 3.10+ CLI and Composite GitHub Action for automated GitHub + Cloudflare SDLC audit evidence collection, deterministic 28-control compliance evaluation, and SARIF 2.1.0 code scanning output.

### Highlights
- **28 Auditor Controls** mapped clause-by-clause to **SOC 2 TSC (`CC6.1–CC8.1`)** and **ISO/IEC 27001:2022 Annex A (`A.5.15, A.5.17, A.8.3–A.8.32`)** across GitHub org/repo SDLC settings, SecOps, PR review sampling, and Cloudflare edge transport/WAF/Logpush.
- **Zero Dependencies & Zero Uploads:** Pure Python 3.10+ stdlib (`pip install soc2-evidence`) executing 100% inside your own CI runner or workstation.
- **SARIF 2.1.0, CSV, JSON & Markdown Outputs:** Native `$GITHUB_STEP_SUMMARY` scorecards and GitHub Code Scanning SARIF alerts.
- **Tamper-Evident Auditor Evidence Binders:** Package multi-repo snapshots locally in your browser with GNU `MANIFEST.sha256` at [SOC2Pack Studio](https://soc2pack.cuhuuhoang.com/).

### Quick Start
```yaml
- uses: everlasting-data-labs/soc2-evidence@v0
  with:
    sample-profile: compliant
    sarif-file: soc2-results.sarif
    fail-on: critical
```
