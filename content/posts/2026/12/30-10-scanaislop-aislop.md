---
title: aislop — AI Code Quality Gate
date: 2026-12-30 10:38:20 +00:00
tags:
  - scanaislop
  - GitHub Actions
draft: false
repo: https://github.com/scanaislop/aislop
marketplace: https://github.com/marketplace/actions/aislop-ai-code-quality-gate
version: v0.26.0
dependentsNumber: "49"
actionType: Composite
actionSummary: |
  The `aislop` GitHub Action helps developers catch and fix code quality issues, such as narrative comments, swallowed exceptions, hidden fallbacks, and other AI-generated code artifacts. It provides scores for every change and runs deterministically without LLMs in the runtime path. The action supports multiple languages including TypeScript, JavaScript, Python, Go, Rust, Ruby, PHP, Java, Scala (beta), C#, and C/C++.
---


Version updated for **https://github.com/scanaislop/aislop** to version **v0.26.0**.

- This action is used across all versions by **49** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aislop-ai-code-quality-gate) to find the latest changes.

## Action Summary

The `aislop` GitHub Action helps developers catch and fix code quality issues, such as narrative comments, swallowed exceptions, hidden fallbacks, and other AI-generated code artifacts. It provides scores for every change and runs deterministically without LLMs in the runtime path. The action supports multiple languages including TypeScript, JavaScript, Python, Go, Rust, Ruby, PHP, Java, Scala (beta), C#, and C/C++.

## What's Changed

- Start the MCP server with `aislop mcp`. MCP fixes now use the installed CLI and work offline.
- Add a VS Code extension, a GitLab CI component and packaging for Docker, Nix and portable Windows installations.
- Keep telemetry off by default in CI and respect project opt-outs in hooks, MCP and partially invalid configurations.
- Preserve user settings when installing hooks and return the expected output for Claude file and stop events.
- Honor `--include` and `--exclude` during fixes. Preserve import bindings, limit duplicate removal to reported entries and leave console calls with potential side effects for manual review.
- Reduce Python false positives for command output, documented re-exports, standard library imports and declared optional dependencies (#676).
- Recognize Go generator markers after long license headers and keep handwritten files in scope when comments mention generated code.
- Report incomplete checks and read current rustfmt and govulncheck output.
- Update dependencies to address advisories in es-toolkit and Hono.

[Installation](https://scanaislop.com/docs/install/) · [Changelog](https://github.com/scanaislop/aislop/blob/v0.26.0/CHANGELOG.md)

