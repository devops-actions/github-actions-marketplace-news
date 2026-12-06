---
title: McpProbe tool surface check
date: 2026-12-06 22:42:11 +00:00
tags:
  - ShmueLior
  - GitHub Actions
draft: false
repo: https://github.com/ShmueLior/mcpprobe
marketplace: https://github.com/marketplace/actions/mcpprobe-tool-surface-check
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The McpProbe GitHub Action automates the testing of MCP server tools, configurations, and tool surfaces. It allows users to snapshot and lint MCP servers against their codebase to catch breaking changes, ensuring compatibility with existing clients. The action runs `mcpprobe` commands in CI to verify that the server's tools match the expected specifications and surface, preventing runtime errors when deploying updates.
---


Version updated for **https://github.com/ShmueLior/mcpprobe** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcpprobe-tool-surface-check) to find the latest changes.

## Action Summary

The McpProbe GitHub Action automates the testing of MCP server tools, configurations, and tool surfaces. It allows users to snapshot and lint MCP servers against their codebase to catch breaking changes, ensuring compatibility with existing clients. The action runs `mcpprobe` commands in CI to verify that the server's tools match the expected specifications and surface, preventing runtime errors when deploying updates.

## What's Changed


McpProbe 1.0.0 is the first stable release. The public API and rule IDs on the [compatibility page](https://github.com/ShmueLior/mcpprobe/blob/main/docs/compatibility.md) are now covered by semver: breaking changes only in a major version.

### Install

```
dotnet add package McpProbe --version 1.0.0
dotnet tool install --global McpProbe.Cli --version 1.0.0
```

GitHub Action:

```yaml
uses: ShmueLior/mcpprobe@v1.0.0
```

Azure Pipelines: pin `ref: refs/tags/v1.0.0` on the `mcpprobe` repository resource.

### What changed since rc.1

- HTTP connection-level failures against `--http` (connection refused, DNS failure, redirect to an unreachable target) now print a wrapped `error:` message naming the URL with a suggested next step, instead of a bare .NET exception. HTTP status errors (401/403/404/500) are unchanged, and the exit code stays 2. (#55)
- A flaky stdio signal test is fixed by serializing stdio-spawning test classes; test-only, no product change. (#56)
- The public API surface is now in `PublicAPI.Shipped.txt`; the compatibility page's library table is reorganized (see below) but no library member was renamed or removed.

### Upgrading from 0.6.x

- MCPP008 (a `required` entry with no matching property) is on by default, same as MCPP001-MCPP007.
- MCPP029 (likely tool-poisoning patterns in descriptions) is on by default under `--fail-on warning`.
- Snapshot diff now classifies `allOf`/`anyOf`/`oneOf` instead of reporting them as an unclassified "review by hand" change. A combinator change that previously passed silently can now fail a snapshot check as breaking. If that happens on an intentional change, rerun with `MCPPROBE_UPDATE_SNAPSHOTS=1` and commit the updated snapshot.
- See the [1.0.0-rc.1 CHANGELOG entry](https://github.com/ShmueLior/mcpprobe/blob/main/CHANGELOG.md) for the full list (elicitation and sampling assertions, `--tool` filtering, `_meta` snapshotting, suggested semver bump on diff, HTML report improvements).

### Compatibility-page naming note

A few library members that were listed as "may change before 1.0" (`McpProbeHost.LintToolsAsync`, `ToolLinter.Lint`, `LintListedContracts`, the `ToolName`/`ToolPattern` fields on lint findings/baselines/suppressions, `MinToolDescriptionLength`/`MinToolDescriptionWords`) are now locked in as stable for the 1.x line, even though their names are tool-biased (they also cover prompts and resource templates). No rename happened for 1.0.0; see docs/compatibility.md for the full stable-surface table.


