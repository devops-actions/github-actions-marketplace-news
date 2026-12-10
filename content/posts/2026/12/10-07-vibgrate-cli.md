---
title: Vibgrate Scan
date: 2026-12-10 07:05:19 +00:00
tags:
  - vibgrate
  - GitHub Actions
draft: false
repo: https://github.com/vibgrate/cli
marketplace: https://github.com/marketplace/actions/vibgrate-scan
version: v2026.1209.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, `@vibgrate/cli`, automates the process of analyzing and assessing software drift within local repositories. It provides a comprehensive set of metrics to determine how far behind a codebase is in terms of lag, dependency age, and EOL proximity, along with prioritized fix lists. The action generates an interactive code graph that can be used for debugging and auditing, enhancing the overall quality and maintainability of software projects.
---


Version updated for **https://github.com/vibgrate/cli** to version **v2026.1209.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vibgrate-scan) to find the latest changes.

## Action Summary

This GitHub Action, `@vibgrate/cli`, automates the process of analyzing and assessing software drift within local repositories. It provides a comprehensive set of metrics to determine how far behind a codebase is in terms of lag, dependency age, and EOL proximity, along with prioritized fix lists. The action generates an interactive code graph that can be used for debugging and auditing, enhancing the overall quality and maintainability of software projects.

## What's Changed

# Vibgrate CLI 2026.1209.1

_Released 2026-12-09_

This release widens what `vg scan` and `vg sbom export` understand, with better runtime detection for PHP and Java, optional Python dependencies from `setup.cfg`, Terraform JSON configurations, Dart lockfiles in the SBOM, and Compose images that use `.env` variables. It also tightens several dependency pins.

## What changed

### Changed

- `vg sbom export` expands Dart's `pubspec.lock`, adding hosted and git packages as transitive `pkg:pub` components. Workspace members without their own lock use the nearest parent `pubspec.lock` inside the scan root.
- `vg scan` reads Terraform and OpenTofu JSON configurations (`.tf.json` and `.tofu.json`).
- `vg scan` falls back to `.php-version` and `.tool-versions` for the PHP runtime.
- `vg scan` falls back to `.java-version`, `.sdkmanrc` and `.tool-versions` for the Java runtime.
- `setup.cfg` `[options.extras_require]` entries are reported as optional Python dependencies.
- The GitHub Actions examples use refreshed pins and document the Action's outputs.

### Fixed

- Docker Compose `image:` values that use `$NAME`, `${NAME}` or `${NAME:-default}` are expanded from a sibling `.env` file, and references that stay unresolved are skipped instead of reported as image names.

### Security

- Dependency pins updated to patched versions of `cross-spawn`, `fast-uri`, `ip-address` and `zod` (via the MCP SDK).

## Thanks

Community contributions in this release came from @noahkhomer18 (Dart `pubspec.lock` in the SBOM, Terraform JSON configurations, PHP and Java runtime fallbacks, `setup.cfg` extras), @Hashemsharaf90 (Compose image variables from `.env`) and @hamids-ai-automations (GitHub Actions examples and Action outputs). Thank you!

## Benchmarks

Two-arm benchmark of this release against 2026.1204.1, interleaved on one runner against the pinned corpus (236 metrics compared).

| Metric | Previous | This release |
| --- | --- | --- |
| Languages with extraction | 19 count | 19 count |
| Definitions extracted (corpus total) | 28118 count | 28118 count |
| Call edges extracted (corpus total) | 21585 count | 21585 count |
| Locate accuracy (top-1) | 0.94 ratio | 0.94 ratio |
| Dependency detection (authored manifest truth) | 0.96 ratio | 0.96 ratio |
| CLI startup (--version, median) | 581.60 ms | 585.20 ms |

3 regression(s) — published, not omitted:
- Token reduction vs baseline agent (equal success): 0.33 → 0.30 (-9.0%)
- Agent tokens with vg (comparable tasks, total): 580971 → 620396 (6.8%)
- Tool calls per task with vg (median, comparable tasks): 6 → 7 (16.7%)

Full report and methodology: https://vibgrate.com/cli/benchmarks

## Install or update

```sh
npm install -g @vibgrate/cli
vg
```

Full changelog: https://vibgrate.com/changelog/cli/2026.1209.1

