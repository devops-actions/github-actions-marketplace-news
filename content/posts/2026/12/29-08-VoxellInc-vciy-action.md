---
title: VCIY Vesper Vulnerability & KEV Receipt Gate
date: 2026-12-29 08:31:58 +00:00
tags:
  - VoxellInc
  - GitHub Actions
draft: false
repo: https://github.com/VoxellInc/vciy-action
marketplace: https://github.com/marketplace/actions/vciy-vesper-vulnerability-kev-receipt-gate
version: v2.0.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, `VoxellInc/vciy-action`, automates vulnerability and KEV receipt triage based on lockfiles, container scans, and SBOM/VEX documents. It evaluates these against CNA, NIST NVD, CISA KEV, and FIRST EPSS receipts. The action posts triage receipts as comments in GitHub PRs, with counts of Act Now (CISA KEV) vulnerabilities, Cleared by Version, Authority Split, and Low Exploit Signal. Keyless mode is supported for public repositories, and it can unlock fail-closed `.trivyignore.yaml` and OpenVEX v0.2.0 in CI using a `$20/mo` VCIY API key or autonomous `vk_` keys from the [https://agents.vciy.com](https://agents.vciy.com) agent portal.
---


Version updated for **https://github.com/VoxellInc/vciy-action** to version **v2.0.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vciy-vesper-vulnerability-kev-receipt-gate) to find the latest changes.

## Action Summary

This GitHub Action, `VoxellInc/vciy-action`, automates vulnerability and KEV receipt triage based on lockfiles, container scans, and SBOM/VEX documents. It evaluates these against CNA, NIST NVD, CISA KEV, and FIRST EPSS receipts. The action posts triage receipts as comments in GitHub PRs, with counts of Act Now (CISA KEV) vulnerabilities, Cleared by Version, Authority Split, and Low Exploit Signal. Keyless mode is supported for public repositories, and it can unlock fail-closed `.trivyignore.yaml` and OpenVEX v0.2.0 in CI using a `$20/mo` VCIY API key or autonomous `vk_` keys from the [https://agents.vciy.com](https://agents.vciy.com) agent portal.

## What's Changed

### Highlights

- Publishes `@v2` (`v2.0.1`) release covering lockfile range evaluation, OpenTelemetry gauge export (`vciy.cves.suppressed`, `vciy.premise.broken`), and Vesper scanner crushing.
- Added zero-dependency Go v2 helper package (`github.com/VoxellInc/vciy-action/v2`: `ValidateOpenVEXFile`, `ExtractTrivyFindings`) and full `Apache-2.0` `LICENSE` text for `pkg.go.dev`.
- Expanded `README.md` and GoDoc links across [Receipt Verifier](https://vciy.com/verify), [CVE Safety Leaderboard](https://vciy.com/leaderboard), [CycloneDX & OpenVEX Gate](https://vciy.com/vex), [Trust & Provenance](https://vciy.com/trust), [Scanner Noise vs Vesper](https://vciy.com/compare/trivy-grype-scanner-noise-vs-vesper), and [app.vciy.com](https://app.vciy.com/).
