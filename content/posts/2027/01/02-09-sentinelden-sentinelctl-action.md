---
title: "SentinelDen Studio Audit Action"
date: 2027-01-02 09:32:02 +00:00
tags:
  - "sentinelden"
  - GitHub Actions
draft: false
repo: "https://github.com/sentinelden/sentinelctl-action"
marketplace: "https://github.com/marketplace/actions/sentinelden-studio-audit-action"
version: "v1.8.3"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The SentinelDen Studio Audit GitHub Action automates iOS or Android build audits using the same engine as SentinelDen Studio. It reports findings directly to GitHub's Security tab, providing detailed security information alongside CodeQL results. Key capabilities include Mach-O and APK/DEX parsing, MASVS control coverage, CycloneDX SBOM generation, secret detection, crypto-misuse identification, a policy gate that can fail the build, and support for privacy manifests and protection gates."
---


Version updated for **https://github.com/sentinelden/sentinelctl-action** to version **v1.8.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sentinelden-studio-audit-action) to find the latest changes.

## Action Summary

The SentinelDen Studio Audit GitHub Action automates iOS or Android build audits using the same engine as SentinelDen Studio. It reports findings directly to GitHub's Security tab, providing detailed security information alongside CodeQL results. Key capabilities include Mach-O and APK/DEX parsing, MASVS control coverage, CycloneDX SBOM generation, secret detection, crypto-misuse identification, a policy gate that can fail the build, and support for privacy manifests and protection gates.

## What's Changed

Defaults to sentinelctl 1.22.0, with its amd64 and arm64 Linux digests pinned in the action.

1.22.0 finds what Android release builds hid: a hostname check or a trust manager that accepts any server, also after R8 has renamed its class, and untrusted input that reaches a command or SQL text through an array literal. On iOS, a weak cipher given to `CCCrypt` is named (high), and `require-protections: certificate-pinning` counts a library's pinning only when the app sets it up. A build that passed can fail now.

It also fixes a way for a crafted APK of a few KB to keep a job busy for hours. Update if you audit apps from people you do not trust.

The lowest `sentinelctl-version` the action runs is now 1.21.0 (the current and the previous minor).

