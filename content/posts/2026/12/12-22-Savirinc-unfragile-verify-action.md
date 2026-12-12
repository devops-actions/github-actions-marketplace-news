---
title: Unfragile Verify
date: 2026-12-12 22:56:48 +00:00
tags:
  - Savirinc
  - GitHub Actions
draft: false
repo: https://github.com/Savirinc/unfragile-verify-action
marketplace: https://github.com/marketplace/actions/unfragile-verify
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks MCP servers and AI tools installed or configured in your repository against Unfragile's index, ensuring they are trusted before the build can proceed. It automates security verification without scanning dependencies, focusing on launcher lines and config files, and provides clear verdicts and warnings based on checking results.
---


Version updated for **https://github.com/Savirinc/unfragile-verify-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/unfragile-verify) to find the latest changes.

## Action Summary

This GitHub Action checks MCP servers and AI tools installed or configured in your repository against Unfragile's index, ensuring they are trusted before the build can proceed. It automates security verification without scanning dependencies, focusing on launcher lines and config files, and provides clear verdicts and warnings based on checking results.

## What's Changed

First release.

Unfragile Verify checks the MCP servers and AI tools a repository installs or configures against Unfragile's index, and fails the build when one is flagged.

- Targets: npm:name, pypi:name or mcp:name, one per line, or MCP config files read from the repository (.mcp.json, .vscode/mcp.json, .cursor/mcp.json, gemini-extension.json).
- Fails on a flagged package, on a check that could not run, and when there is nothing to check. "Unverified" means we have not checked it, not that it is bad; it passes unless you set fail-on to unverified.
- Runs the check outside your repository, from the public npm registry, with the @unfragile/mcp-server package at an exact version.
- Not a dependency scanner. Linux and macOS runners only.

Pin the Action to a full commit SHA and set permissions: contents: read. See the README.
