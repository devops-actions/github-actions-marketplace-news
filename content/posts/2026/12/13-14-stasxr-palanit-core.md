---
title: Palanit Core
date: 2026-12-13 14:48:44 +00:00
tags:
  - stasxr
  - GitHub Actions
draft: false
repo: https://github.com/stasxr/palanit-core
marketplace: https://github.com/marketplace/actions/palanit-core
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Palanit Core is an AI security tool that scans MCP servers and AI-agent tool manifests to detect hidden risks. It flags malicious tools by analyzing their descriptions, descriptions of server configurations, and hidden commands, ensuring that the agent does not execute risky actions. The action uses no external dependencies and is fast and local, running on a user's machine without sending any data anywhere. It is CI-ready and exits with `1` on HIGH+ findings to fail builds if a poisoned tool is detected.
---


Version updated for **https://github.com/stasxr/palanit-core** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/palanit-core) to find the latest changes.

## Action Summary

Palanit Core is an AI security tool that scans MCP servers and AI-agent tool manifests to detect hidden risks. It flags malicious tools by analyzing their descriptions, descriptions of server configurations, and hidden commands, ensuring that the agent does not execute risky actions. The action uses no external dependencies and is fast and local, running on a user's machine without sending any data anywhere. It is CI-ready and exits with `1` on HIGH+ findings to fail builds if a poisoned tool is detected.

## What's Changed

## Palanit Core 0.2.0

- Review local MCP server configurations or complete tool lists before approving updates. Report added, removed and modified entries without printing configuration values.
- Summarize declared CycloneDX cryptographic assets for post-quantum migration planning. This does not test live encryption or certify quantum resistance.
- Includes MCP tool annotations, recursion limits and version alignment from the previously unreleased 0.1.4 work.
- The optional MCP extra needs Python 3.10+ and SDK 1.30+ or 2.2+ (below 3). The standalone CLI still supports Python 3.9 without runtime dependencies.

Install with `python -m pip install --upgrade palanit-core==0.2.0`.

