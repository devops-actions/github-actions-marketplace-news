---
title: Swift Complexity Analysis
date: 2026-12-29 23:36:27 +00:00
tags:
  - fummicc1
  - GitHub Actions
draft: false
repo: https://github.com/fummicc1/swift-complexity
marketplace: https://github.com/marketplace/actions/swift-complexity-analysis
version: v1.10.0
dependentsNumber: "5"
actionType: Composite
actionSummary: |
  The swift-complexity GitHub Action measures and reports the complexity of Swift code functions and types using Cyclomatic and Cognitive Complexity metrics, LCOM4 cohesion, and coupling. It can fail a build if any function exceeds a specified threshold, providing detailed information on problematic files and methods. The action supports multiple formats for output and provides options to exclude specific paths or directories.
---


Version updated for **https://github.com/fummicc1/swift-complexity** to version **v1.10.0**.

- This action is used across all versions by **5** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/swift-complexity-analysis) to find the latest changes.

## Action Summary

The swift-complexity GitHub Action measures and reports the complexity of Swift code functions and types using Cyclomatic and Cognitive Complexity metrics, LCOM4 cohesion, and coupling. It can fail a build if any function exceeds a specified threshold, providing detailed information on problematic files and methods. The action supports multiple formats for output and provides options to exclude specific paths or directories.

## What's Changed

## Highlights

### Behavior changes

- `--exclude` now also applies to the extensions LCOM4 finds in the index.
  Previously the index supplied extensions from every built file, excluded or
  not, so test helpers in a test bundle's `extension Foo` counted toward
  `Foo`: each one that touched its own properties formed a new group, and
  LCOM4 and `methodCount` came out too high. An extension in a file that
  `--exclude` matches no longer counts, even when that file is outside the
  analyzed paths. Extensions from other modules still count when their file
  is not excluded. To leave test code out, pass a pattern such as
  `--exclude '/Tests/'`. Patterns match the path the index recorded, which
  can be a resolved one such as `/private/tmp/…` for `/tmp/…`.

### New features

- `--explain` with `--lcom4` lists the groups behind each LCOM4 of 2 or more:
  the methods of each group and the properties they use, largest group first.
  Until now the report gave only the number, so finding where a type could be
  split meant reading every method. JSON adds a `groups` array to the type,
  XML a `<groups>` element, and the text format an `LCOM4 groups` section.
  The MCP `analyze_complexity` tool returns the same groups with `explain`
  and `lcom4`. Without `--explain` the output does not change.

## Installation

### CLI Tool (SwiftComplexityCLI)

Download the appropriate binary for your platform:
- **macOS Apple Silicon (M1/M2/M3)**: `SwiftComplexityCLI-1.10.0-macos-arm64.tar.gz`
- **macOS Intel**: `SwiftComplexityCLI-1.10.0-macos-x86_64.tar.gz`
- **Linux x86_64**: `SwiftComplexityCLI-1.10.0-linux-x86_64.tar.gz`
- **Linux arm64**: `SwiftComplexityCLI-1.10.0-linux-aarch64.tar.gz`

```bash
tar -xzf SwiftComplexityCLI-1.10.0-*.tar.gz
cd SwiftComplexityCLI-1.10.0-*
./install.sh
```

### MCP Server (SwiftComplexityMCP)

Download the MCP server for LLM agent integration:
- **macOS Apple Silicon (M1/M2/M3)**: `SwiftComplexityMCP-1.10.0-macos-arm64.tar.gz`
- **macOS Intel**: `SwiftComplexityMCP-1.10.0-macos-x86_64.tar.gz`
- **Linux x86_64**: `SwiftComplexityMCP-1.10.0-linux-x86_64.tar.gz`
- **Linux arm64**: `SwiftComplexityMCP-1.10.0-linux-aarch64.tar.gz`

```bash
tar -xzf SwiftComplexityMCP-1.10.0-*.tar.gz
cd SwiftComplexityMCP-1.10.0-*
./install.sh
```

### Artifact Bundle ([nest](https://github.com/mtj0928/nest))

```bash
nest install fummicc1/swift-complexity
```

Or download the artifact bundle directly:
- **SwiftComplexityCLI**: `swift-complexity.artifactbundle.zip`
- **SwiftComplexityMCP**: `swift-complexity-mcp.artifactbundle.zip`

### Build from Source

```bash
git clone https://github.com/fummicc1/swift-complexity.git
cd swift-complexity
git checkout v1.10.0
# --traits IndexStore enables LCOM4 and coupling (off by default)
swift build -c release --traits IndexStore
```

## Verification

```bash
shasum -a 256 -c SwiftComplexityCLI-1.10.0-*.tar.gz.sha256
shasum -a 256 -c SwiftComplexityMCP-1.10.0-*.tar.gz.sha256
shasum -a 256 -c swift-complexity.artifactbundle.zip.sha256
shasum -a 256 -c swift-complexity-mcp.artifactbundle.zip.sha256
```


<!-- Release notes generated using configuration in .github/release.yml at main -->

## What's Changed
### Breaking Changes
* fix(LCOMExclude): adds exclude pattern for LCOM calculations so test or other extensions can be ignored by @a-karseka in https://github.com/fummicc1/swift-complexity/pull/87
### New Features
* feat: List the groups behind an LCOM4 value with --explain by @fummicc1 in https://github.com/fummicc1/swift-complexity/pull/95
### Documentation
* docs: Pin the plugin examples to the 1.9.0 release commit by @fummicc1 in https://github.com/fummicc1/swift-complexity/pull/92
* docs: Use the installed command name in the README examples by @fummicc1 in https://github.com/fummicc1/swift-complexity/pull/93
* docs: Restructure the README as an entry point to the user guide by @fummicc1 in https://github.com/fummicc1/swift-complexity/pull/94


**Full Changelog**: https://github.com/fummicc1/swift-complexity/compare/v1.9.0...v1.10.0
