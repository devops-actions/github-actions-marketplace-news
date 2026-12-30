---
title: Commercial Runtime & AI-Weights License Audit Gate
date: 2026-12-30 01:48:55 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/runtime-ai-license-gate
marketplace: https://github.com/marketplace/actions/commercial-runtime-ai-weights-license-audit-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action (`node24`) audits Oracle JDK commercial license traps, BSL 1.1 / SSPL 1.0 / Elastic 2.0 / RSALv2 / Commons Clause / AGPL-3.0 / GPL dependencies, AI model-weight licenses, HuggingFace commit-SHA pinning, `trust_remote_code=True`, and unsafe `torch.load` / `pickle` deserialization by scanning Dockerfiles, CI workflows, package manifests, and binary weight files. It provides deterministic outputs in SARIF 2.1.0, GitHub Step Summary Markdown + SHA-256 digest, SHA-256 JSON integrity envelope, and RFC 4180 CSV (CWE-1236 protected) without runtime/dev dependencies or API keys.
---


Version updated for **https://github.com/datadock-labs/runtime-ai-license-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/commercial-runtime-ai-weights-license-audit-gate) to find the latest changes.

## Action Summary

The GitHub Action (`node24`) audits Oracle JDK commercial license traps, BSL 1.1 / SSPL 1.0 / Elastic 2.0 / RSALv2 / Commons Clause / AGPL-3.0 / GPL dependencies, AI model-weight licenses, HuggingFace commit-SHA pinning, `trust_remote_code=True`, and unsafe `torch.load` / `pickle` deserialization by scanning Dockerfiles, CI workflows, package manifests, and binary weight files. It provides deterministic outputs in SARIF 2.1.0, GitHub Step Summary Markdown + SHA-256 digest, SHA-256 JSON integrity envelope, and RFC 4180 CSV (CWE-1236 protected) without runtime/dev dependencies or API keys.

## What's Changed

Offline Oracle JDK, BSL/SSPL/AGPL & AI model-weight license/pickle audit gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-runtime-ai-license-gate.html
- Support: https://datadock-labs.github.io/support.html
