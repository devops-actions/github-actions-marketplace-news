---
title: McpProbe tool surface check
date: 2026-12-12 22:53:10 +00:00
tags:
  - ShmueLior
  - GitHub Actions
draft: false
repo: https://github.com/ShmueLior/mcpprobe
marketplace: https://github.com/marketplace/actions/mcpprobe-tool-surface-check
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  McpProbe is a .NET test kit designed to automate testing of C# MCP server implementations using the ModelContextProtocol SDK. It allows developers to start servers in memory, perform assertions on tool responses and surfaces, and validate the consistency of tool definitions through surface snapshots and lint rules. The action integrates with GitHub Actions for CI/CD processes, enabling snapshot and lint checks directly from the repository's workflows.
---


Version updated for **https://github.com/ShmueLior/mcpprobe** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcpprobe-tool-surface-check) to find the latest changes.

## Action Summary

McpProbe is a .NET test kit designed to automate testing of C# MCP server implementations using the ModelContextProtocol SDK. It allows developers to start servers in memory, perform assertions on tool responses and surfaces, and validate the consistency of tool definitions through surface snapshots and lint rules. The action integrates with GitHub Actions for CI/CD processes, enabling snapshot and lint checks directly from the repository's workflows.

## What's Changed

McpProbe 1.1.0

### Install

```
dotnet add package McpProbe --version 1.1.0
dotnet tool install --global McpProbe.Cli --version 1.1.0
```

GitHub Action:

```yaml
uses: ShmueLior/mcpprobe@v1.1.0
```

Azure Pipelines: pin `ref: refs/tags/v1.1.0` on the `mcpprobe` repository resource.

GitLab CI: point the `include: remote` URL and `MCPPROBE_REF` at `v1.1.0`, the first release tag that contains the GitLab template.

### Added

- `mcpprobe conform --http <url>`: a thin wrapper around the official MCP protocol conformance suite (`@modelcontextprotocol/conformance@0.1.16`, pinned). It maps the runner's result onto exit 0/1/2 and merges every scenario's result into one `checks.json` in `--output <dir>`. Missing Node/`npx` is exit 2. A run that exits 0 but writes no `checks.json` is also exit 2. `--stdio` is a usage error, since the official suite is HTTP-only. Needs Node.js. (#62)
- A GitLab CI template (`templates/gitlab-ci/mcpprobe.gitlab-ci.yml`) that installs `McpProbe.Cli` and runs `diff` and `lint`, matching the GitHub Action and the Azure Pipelines template. Include it and extend `.mcpprobe-check` from your own job. (#59)
- Tool snapshots can also record and compare prompts and resource templates (names, descriptions, prompt arguments, template URIs). `formatVersion` stays 1 and the new sections are omitted when not captured, so existing tool-only snapshots keep working. Listed resources are opt-in via `SnapshotOptions.IncludeResources` or `--resources` on `snapshot` and `diff`. (#58)
- MCPP030: flags the server's initialize `instructions` when they are longer than `LintOptions.MaxServerInstructionsLength` (4000 by default) or contain the tool-poisoning patterns MCPP029 looks for. Missing `instructions` is not a finding. (#60)

### Fixed

- Pinned `System.Text.Json` to 10.0.16, which fixes two known high-severity denial-of-service advisories ([GHSA-jhxf-6qff-p2jg](https://github.com/advisories/GHSA-jhxf-6qff-p2jg), [GHSA-mr7c-36pq-2g89](https://github.com/advisories/GHSA-mr7c-36pq-2g89)) in the version NuGet was otherwise resolving. (#61)

### Upgrading from 1.0.0

- No breaking changes. Existing snapshots, baselines and CI setups keep working.
- MCPP030 runs by default when a live server's instructions are listed, so `lint` can report a new finding for very long instructions or instructions with poisoning patterns. Turn it off with `--rule MCPP030=none` if needed.
- The new public API from this release is now in `PublicAPI.Shipped.txt`.

Full list in the [CHANGELOG](https://github.com/ShmueLior/mcpprobe/blob/v1.1.0/CHANGELOG.md).

