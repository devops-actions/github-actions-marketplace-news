---
title: AI Crypto Auditor
date: 2027-01-01 02:52:43 +00:00
tags:
  - AKzar1el
  - GitHub Actions
draft: false
repo: https://github.com/AKzar1el/ai-crypto-auditor
marketplace: https://github.com/marketplace/actions/ai-crypto-auditor
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The AI Crypto Auditor GitHub Action automatically audits smart contracts and crypto trading scripts for security vulnerabilities and gas optimizations using an AI provider on every Pull Request. It provides actionable findings in review comments, helping developers identify and fix potential issues before merging their changes into the main codebase.
---


Version updated for **https://github.com/AKzar1el/ai-crypto-auditor** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-crypto-auditor) to find the latest changes.

## Action Summary

The AI Crypto Auditor GitHub Action automatically audits smart contracts and crypto trading scripts for security vulnerabilities and gas optimizations using an AI provider on every Pull Request. It provides actionable findings in review comments, helping developers identify and fix potential issues before merging their changes into the main codebase.

## What's Changed

## Highlights
This release consolidates the work since v1.0.2.
- Provider-free scope preview, verified PR revisions, file and source-byte limits.
- Guarded audit workflow with independently reconciled coverage, report links and partial-failure diagnostics.
- Offline scope and coverage record validation, review queues and copy-ready Markdown checklists.
- Six configurable provider routes, revision-pinned source and explicit credential/disclosure boundaries.
- Node.js 24 runtime, updated dependencies, frozen builds, and bundled license notices. Generated dependencies are no longer tracked.

## Verification
940/940 offline tests passed; the bundle rebuilt byte-for-byte from a fresh locked install. The dependency audit reported zero advisories (previously 18). The release PR passed hosted CI. No live model APIs were called. Audit reports are review evidence, not proof of vulnerability-free source.

The Action ZIP contains the distribution, pinned workflow examples, offline verifier, synthetic fixtures and license notices. Verify it with SHA256SUMS. Use the reviewed commit pins in the examples or `AKzar1el/ai-crypto-auditor@v1.1.0`.

Release prep: https://github.com/AKzar1el/ai-crypto-auditor/pull/42
