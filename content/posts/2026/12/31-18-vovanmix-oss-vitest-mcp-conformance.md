---
title: MCP Protocol Conformance Runner (2025-11-25 & 2026-07-28)
date: 2026-12-31 18:02:28 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/vitest-mcp-conformance
marketplace: https://github.com/marketplace/actions/mcp-protocol-conformance-runner-2025-11-25-2026-07-28
version: v0.1.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, `vitest-mcp-conformance`, is designed to automate the verification of Model Context Protocol (MCP) wire conformance for various SDK transports and servers. It supports dual-revision testing with both stateful (`2025-11-25`) and stateless (`2026-07-28`) revisions, integrates with Vitest for native assertion capabilities, and includes a built-in OAuth 2.1 mock server to test compliance with RFCs. The tool also supports HAR redaction and SARIF/JUnit output generation.
---


Version updated for **https://github.com/vovanmix-oss/vitest-mcp-conformance** to version **v0.1.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-protocol-conformance-runner-2025-11-25-2026-07-28) to find the latest changes.

## Action Summary

This GitHub Action, `vitest-mcp-conformance`, is designed to automate the verification of Model Context Protocol (MCP) wire conformance for various SDK transports and servers. It supports dual-revision testing with both stateful (`2025-11-25`) and stateless (`2026-07-28`) revisions, integrates with Vitest for native assertion capabilities, and includes a built-in OAuth 2.1 mock server to test compliance with RFCs. The tool also supports HAR redaction and SARIF/JUnit output generation.

## What's Changed

Hardened `v0.1.1` release of `vitest-mcp-conformance`.

- Prebundled zero-install `action/cli.mjs` composite GitHub Action entrypoint and symlinked `bin` CLI resolution
- Official `2025-11-25` (default) & `2026-07-28` MCP wire-protocol conformance, keep-alive SSE streaming with fast-fail notification-ID cancellation, and SDK `InMemoryTransport` support
- Hardened OAuth 2.1 DCR/PKCE mock server, `transport.onclose` pending-request rejection, and sanitized HAR 1.2 + SARIF 2.1.0 CI outputs
