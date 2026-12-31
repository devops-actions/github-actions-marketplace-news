---
title: MCP Protocol Conformance Runner (2025-11-25 & 2026-07-28)
date: 2026-12-31 02:55:45 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/vitest-mcp-conformance
marketplace: https://github.com/marketplace/actions/mcp-protocol-conformance-runner-2025-11-25-2026-07-28
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `vitest-mcp-conformance` action is a comprehensive tool designed to automate the testing and validation of Model Context Protocol (MCP) servers and clients. It supports verifying wire conformance across different protocol revisions, including both stateful (`2025-11-25`) and stateless (`2026-07-28`) versions. The action integrates with Vitest for native assertion testing and provides a CLI interface for running tests against MCP servers, saving HAR 1.2 wire traces, and generating SARIF/JUnit reports. It also includes built-in support for OAuth 2.1 mock server functionalities to test protocol metadata and resource access.
---


Version updated for **https://github.com/vovanmix-oss/vitest-mcp-conformance** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-protocol-conformance-runner-2025-11-25-2026-07-28) to find the latest changes.

## Action Summary

The `vitest-mcp-conformance` action is a comprehensive tool designed to automate the testing and validation of Model Context Protocol (MCP) servers and clients. It supports verifying wire conformance across different protocol revisions, including both stateful (`2025-11-25`) and stateless (`2026-07-28`) versions. The action integrates with Vitest for native assertion testing and provides a CLI interface for running tests against MCP servers, saving HAR 1.2 wire traces, and generating SARIF/JUnit reports. It also includes built-in support for OAuth 2.1 mock server functionalities to test protocol metadata and resource access.

## What's Changed

Initial GitHub Marketplace release of `vitest-mcp-conformance` (`v0.1.0`).

- Dual-revision Model Context Protocol (`2025-11-25` & `2026-07-28`) wire-conformance CI test runner
- Produces sanitized HAR 1.2 and SARIF 2.1.0 outputs
- Runs locally inside GitHub Actions with composite `action/cli.mjs` / `dist/cli.js` execution
- MIT licensed, zero telemetry
