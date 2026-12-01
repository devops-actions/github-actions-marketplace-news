---
title: MergeNotary AI-PR SoD Gate & Cryptographic Notary
date: 2026-12-01 22:41:42 +00:00
tags:
  - theperipetycompany
  - GitHub Actions
draft: false
repo: https://github.com/theperipetycompany/merge-notary-action
marketplace: https://github.com/marketplace/actions/mergenotary-ai-pr-sod-gate-cryptographic-notary
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The MergeNotary GitHub Action automates the verification of AI-PR segregation-of-duties (SoD) self-approval loopholes and ensures tamper-evident Ed25519 + RFC-3161 receipts. It checks if all commit authors are unique, ensuring no one commits multiple times in a single PR.
---


Version updated for **https://github.com/theperipetycompany/merge-notary-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mergenotary-ai-pr-sod-gate-cryptographic-notary) to find the latest changes.

## Action Summary

The MergeNotary GitHub Action automates the verification of AI-PR segregation-of-duties (SoD) self-approval loopholes and ensures tamper-evident Ed25519 + RFC-3161 receipts. It checks if all commit authors are unique, ensuring no one commits multiple times in a single PR.

## What's Changed

Hardened AI-PR attribution (excludes post-PR review/check runs from trigger correlation), RFC-3161 fail-closed digest verification, binder signature-stripping protection, sanitized GITHUB_STEP_SUMMARY outputs, and strict Action input validation. Pinned SHA: `3c8cf57be4222c8f2083eb8792199cc27b1ebc2a`.
