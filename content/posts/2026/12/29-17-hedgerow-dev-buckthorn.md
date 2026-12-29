---
title: Buckthorn dependency check
date: 2026-12-29 17:10:36 +00:00
tags:
  - hedgerow-dev
  - GitHub Actions
draft: false
repo: https://github.com/hedgerow-dev/buckthorn
marketplace: https://github.com/marketplace/actions/buckthorn-dependency-check
version: v0.6.5
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Buckthorn checks Python, npm, and NuGet packages for malicious code before installation to prevent unauthorized execution. It offers an alternative to sandboxing in CI/CD workflows and helps manage dependencies securely.**
---


Version updated for **https://github.com/hedgerow-dev/buckthorn** to version **v0.6.5**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/buckthorn-dependency-check) to find the latest changes.

## Action Summary

**Buckthorn checks Python, npm, and NuGet packages for malicious code before installation to prevent unauthorized execution. It offers an alternative to sandboxing in CI/CD workflows and helps manage dependencies securely.**

## What's Changed

- Hardened Hugging Face remote-code scanning (`buckthorn/hf.py`): added `BKT-HF-011` (import/load-time local file mutation or deletion), `BKT-HF-012` (unconditional exception raised at module import, including class bodies, `try/finally`, and local helpers with no reachable `return`), and `BKT-HF-013` (hardcoded absolute host path I/O at model load).
- Hardened Python AST scanning (`buckthorn/code.py`): added cloud storage SDK clients (`boto3`, Google Cloud Storage, Azure Blob Storage) as network clients, extended credential paths with `/proc/*/environ`, `/etc/shadow`, `/var/run/docker.sock`, and `/var/run/secrets/kubernetes.io`, and detected dynamic f-string and string-concatenation credential paths.
- `buckthorn proxy` returns a plain-text usage hint on `GET /` instead of a 404.
- `buckthorn init` pins the Action and pre-commit hook to v0.6.4.
