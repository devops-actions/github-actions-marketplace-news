---
title: TAVARDT US DMARC, SPF & DKIM Auditor (CISA BOD 18-01)
date: 2026-12-30 00:07:44 +00:00
tags:
  - TAVARDT-USA
  - GitHub Actions
draft: false
repo: https://github.com/TAVARDT-USA/dmarc-spf-cisa-bod-18-01-auditor
marketplace: https://github.com/marketplace/actions/tavardt-us-dmarc-spf-dkim-auditor-cisa-bod-18-01
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action audits DMARC, SPF, and DKIM records for a given domain to ensure compliance with CISA Binding Operational Directive 18-01 (CISBOD). It provides a CLI interface and integrates seamlessly into CI/CD pipelines. The tool uses Python and the standard library to query DNS-over-HTTPS records without external dependencies.
---


Version updated for **https://github.com/TAVARDT-USA/dmarc-spf-cisa-bod-18-01-auditor** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tavardt-us-dmarc-spf-dkim-auditor-cisa-bod-18-01) to find the latest changes.

## Action Summary

This GitHub Action audits DMARC, SPF, and DKIM records for a given domain to ensure compliance with CISA Binding Operational Directive 18-01 (CISBOD). It provides a CLI interface and integrates seamlessly into CI/CD pipelines. The tool uses Python and the standard library to query DNS-over-HTTPS records without external dependencies.

## What's Changed

Zero-dependency DNS-over-HTTPS auditor verifying DMARC p=reject, aggregate reporting (rua), SPF (-all), and DKIM alignment against CISA BOD 18-01.
