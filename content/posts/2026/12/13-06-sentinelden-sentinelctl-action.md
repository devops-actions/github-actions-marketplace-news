---
title: SentinelDen Studio Audit Action
date: 2026-12-13 06:48:59 +00:00
tags:
  - sentinelden
  - GitHub Actions
draft: false
repo: https://github.com/sentinelden/sentinelctl-action
marketplace: https://github.com/marketplace/actions/sentinelden-studio-audit-action
version: v1.8.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates security audits of iOS or Android builds on pull requests. It uses SentinelDen Studio's audit engine to identify potential vulnerabilities, including Mach-O and APK/DEX parsing, MASVS control coverage, CycloneDX SBOMs, secret detection, crypto-misuse, policy gates, and protection and privacy manifest checks. The action can report findings in GitHub's Security tab alongside CodeQL's, using SARIF for integration. Users can customize rules, protect against specific protections, compare privacy manifests, and enforce license keys.
---


Version updated for **https://github.com/sentinelden/sentinelctl-action** to version **v1.8.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sentinelden-studio-audit-action) to find the latest changes.

## Action Summary

This GitHub Action automates security audits of iOS or Android builds on pull requests. It uses SentinelDen Studio's audit engine to identify potential vulnerabilities, including Mach-O and APK/DEX parsing, MASVS control coverage, CycloneDX SBOMs, secret detection, crypto-misuse, policy gates, and protection and privacy manifest checks. The action can report findings in GitHub's Security tab alongside CodeQL's, using SARIF for integration. Users can customize rules, protect against specific protections, compare privacy manifests, and enforce license keys.

## What's Changed

Defaults to sentinelctl 1.21.0, with its amd64 and arm64 Linux digests pinned in the action.

In 1.21.0, `--json` writes a versioned result that validates against a published JSON Schema (https://sentinelden.com/schemas/assessment-result/v1.json): every field it wrote before, plus the target's SHA-256 and the MASVS control matrix. A truncated binary now fails the audit with exit 3 instead of auditing as nearly clean, and detectors no longer report what cannot be a risk, such as constant root-check commands or a bundled library's own code.

The lowest `sentinelctl-version` the action runs is now 1.20.0 (the current and the previous minor), and the `v1` tag now points here.

