---
title: vciy VEX & CISA KEV Receipt Gate
date: 2026-12-05 14:20:42 +00:00
tags:
  - VoxellInc
  - GitHub Actions
draft: false
repo: https://github.com/VoxellInc/vciy-action
marketplace: https://github.com/marketplace/actions/vciy-vex-cisa-kev-receipt-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Vesper Scanner Crusher GitHub Action automates the process of reviewing security vulnerabilities found in scans (Trivy JSON, Grype JSON, Snyk JSON, SARIF 2.1.0, CycloneDX, OpenVEX, or CSV) against dated CNA, NIST NVD, CISA KEV, and FIRST EPSS receipts. It posts idempotent Pull Request rebuttal tables with CVE receipt links and status badges when running on pull requests, audits CycloneDX VEX and OpenVEX to catch active CISA KEV contradictions before an unvetted `not_affected` suppression merges into `main`, and works immediately without requiring an API key.
---


Version updated for **https://github.com/VoxellInc/vciy-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vciy-vex-cisa-kev-receipt-gate) to find the latest changes.

## Action Summary

The Vesper Scanner Crusher GitHub Action automates the process of reviewing security vulnerabilities found in scans (Trivy JSON, Grype JSON, Snyk JSON, SARIF 2.1.0, CycloneDX, OpenVEX, or CSV) against dated CNA, NIST NVD, CISA KEV, and FIRST EPSS receipts. It posts idempotent Pull Request rebuttal tables with CVE receipt links and status badges when running on pull requests, audits CycloneDX VEX and OpenVEX to catch active CISA KEV contradictions before an unvetted `not_affected` suppression merges into `main`, and works immediately without requiring an API key.

## What's Changed

## vciy-action v1.0.0

- **Zero-key scanner crushing (`scan-file` / `report-path`)**: Drop Trivy JSON, Grype JSON, Snyk JSON, SARIF 2.1.0, CycloneDX, OpenVEX, or CSV reports to isolate active CISA KEV obligations from version-cleared backports and CNA-vs-NVD score splits.
- **Upstream fix-commit & sibling-handler auditing (`patch-cve` + `patch-target`)**: Audit GitHub commits, PR URLs, or local unified diffs via `vciy_audit_patch`.
- **CycloneDX / OpenVEX / CSAF KEV conflict gate (`vex-file` + `mint`)**: Block unvetted `not_affected` suppressions that contradict active CISA KEV obligations and optionally batch-mint immutable Vulnerability Decision Records.
- **Idempotent Pull Request comments (`comment-pr: 'true'`)**: Posts dated CVE receipts (`https://vciy.com/cve/CVE-...`) and links to [Weekly Authority Splits](https://vciy.com/disagreements).
