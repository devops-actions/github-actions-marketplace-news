---
title: "ReelMCP Verify & Diff"
date: 2027-01-02 01:43:23 +00:00
tags:
  - "ductinhkzz"
  - GitHub Actions
draft: false
repo: "https://github.com/ductinhkzz/reelmcp"
marketplace: "https://github.com/marketplace/actions/reelmcp-verify-diff"
version: "v0.1.2"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "ReelMCP is a GitHub Action that helps developers record, replay, and verify live Model Context Protocol (MCP) sessions in deterministic, redacted `.mcp-tape.json` cassettes. It automates the process of detecting context-window token bloat, tool-poisoning rug-pulls, preventing secret/canary leaks, and ensuring zero-secret CI contracts. The action provides features like schema gating, canary verification, seeded chaos, and zero leak detection in CI pipelines."
---


Version updated for **https://github.com/ductinhkzz/reelmcp** to version **v0.1.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/reelmcp-verify-diff) to find the latest changes.

## Action Summary

ReelMCP is a GitHub Action that helps developers record, replay, and verify live Model Context Protocol (MCP) sessions in deterministic, redacted `.mcp-tape.json` cassettes. It automates the process of detecting context-window token bloat, tool-poisoning rug-pulls, preventing secret/canary leaks, and ensuring zero-secret CI contracts. The action provides features like schema gating, canary verification, seeded chaos, and zero leak detection in CI pipelines.

## What's Changed

### Changed

- **Schema Diff Performance:** Replaced redundant key-sorting `canonicalJson` with native `JSON.stringify` in `estimateCapabilitiesTokens`, cutting 1,000-tool cyclic `$ref` diff time from `25.09 ms` to `14.70 ms` with identical token counts.
- **GitHub Actions Marketplace Readiness:** Shortened `action.yml` description to `<= 125` characters, bumped default CLI version to `0.1.2`, and added GitHub Action usage docs to `README.md`.

