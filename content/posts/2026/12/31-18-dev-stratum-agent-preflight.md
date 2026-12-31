---
title: Agent Preflight Security Gate
date: 2026-12-31 18:15:06 +00:00
tags:
  - dev-stratum
  - GitHub Actions
draft: false
repo: https://github.com/dev-stratum/agent-preflight
marketplace: https://github.com/marketplace/actions/agent-preflight-security-gate
version: v0.7.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action checks and previews the retirement of AI models in Python code to help developers transition before model deprecation. It automates the identification of deprecated APIs and potential security issues by scanning files offline, providing a preview of changes without modifying them, and generating reports on findings. The action supports various programming languages and frameworks through runtime SDKs.
---


Version updated for **https://github.com/dev-stratum/agent-preflight** to version **v0.7.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-preflight-security-gate) to find the latest changes.

## Action Summary

This GitHub Action checks and previews the retirement of AI models in Python code to help developers transition before model deprecation. It automates the identification of deprecated APIs and potential security issues by scanning files offline, providing a preview of changes without modifying them, and generating reports on findings. The action supports various programming languages and frameworks through runtime SDKs.

## What's Changed

**Action security update.** Upgrade to `dev-stratum/agent-preflight@v0.7.2` before scanning untrusted checkouts. Earlier versions could load Python modules from the project being checked or inherited search paths. All five commands now use the interpreter from a pinned setup step in isolated mode, with the Action's own source directory. Keep workflow permissions read-only and use a trusted copy of the Action.

Download `agent-preflight.pyz`, check its SHA-256 against `SHA256SUMS.txt`, then run the following command with Python 3.10 or newer.

```sh
python -I -S agent-preflight.pyz demo
```

The built-in example previews a text model change and shows why a speech migration still needs review. The demo runs entirely in memory. The download includes the full CLI and works without installing packages.

The release also includes `aibom.cdx.json` and `owasp-asi-scorecard.md`. The release workflow rebuilds all three assets from the tagged source and compares their bytes and checksums.

