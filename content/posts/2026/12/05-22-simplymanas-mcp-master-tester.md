---
title: MCP Master Tester
date: 2026-12-05 22:29:54 +00:00
tags:
  - simplymanas
  - GitHub Actions
draft: false
repo: https://github.com/simplymanas/mcp-master-tester
marketplace: https://github.com/marketplace/actions/mcp-master-tester
version: v1.14.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The MCP Master Tester is a tool for testing and debugging any MCP (Model Context Protocol) server in a local web UI, offering features such as linting, smoke tests, breaking-change detection, tool selection evaluation, and registry checks. It allows you to run tools on the server and view detailed logs, resource information, and execution statistics.
---


Version updated for **https://github.com/simplymanas/mcp-master-tester** to version **v1.14.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-master-tester) to find the latest changes.

## Action Summary

The MCP Master Tester is a tool for testing and debugging any MCP (Model Context Protocol) server in a local web UI, offering features such as linting, smoke tests, breaking-change detection, tool selection evaluation, and registry checks. It allows you to run tools on the server and view detailed logs, resource information, and execution statistics.

## What's Changed

MCP protocol version 2026-07-28, a command that checks a server against its rules, and the container image on GitHub Container Registry.

### Added

- **MCP protocol version 2026-07-28.** The stateless revision drops the `initialize` handshake and the session. Every command and the web UI now ask the server with `server/discover` first, connect without a handshake when it supports 2026-07-28, and fall back to `initialize` for older servers. The version they settled on is shown in the connection panel, at the top of each command's output, and as `server.protocolVersion` in JSON output. See "Protocol versions" in the README.
- **`spec`: check a server against the rules of 2026-07-28.** `server/discover`, `resultType` on every result, cache hints on the list results, a stable tool order, and how the server rejects an unsupported version, an unknown method, a missing resource and (over HTTP) a header that doesn't match the body, with the right error codes and HTTP status. Each finding comes with a fix. Also in the Action as the opt-in check `spec`, with `spec-fail-on`.
- **`--protocol <version>`** (the Action input `protocol`, and a Protocol menu in the connection panel): `auto` by default, or one version the server must support. If it doesn't, the command exits with code 2.
- **The container image is published to GitHub Container Registry on every release:** `docker run --rm ghcr.io/simplymanas/mcp-master-tester lint --url https://example.com/mcp`, for `linux/amd64` and `linux/arm64`. Contributed by Mohamed Salah (#80).

### Changed

- The MCP client is now the v2 TypeScript SDK (`@modelcontextprotocol/client` 2.4), replacing `@modelcontextprotocol/sdk` 1.x. Installing takes about 5 MB less (22 MB instead of 27 MB).
- On stdio, `auto` asks `server/discover` through a short-lived second copy of the server, because some older servers exit when the first message isn't `initialize`. Pass `--protocol` with a version to skip this.
- Lists (tools, resources, prompts) are always fetched from the server, never from a cached copy, even when a 2026-07-28 server's `ttlMs` would allow one.

Full list in the [CHANGELOG](https://github.com/simplymanas/mcp-master-tester/blob/main/CHANGELOG.md).

Upgrade: `npx mcp-master-tester@latest`, `@v1` / `@v1.14.0` for the Action, or `ghcr.io/simplymanas/mcp-master-tester:1.14.0`.

