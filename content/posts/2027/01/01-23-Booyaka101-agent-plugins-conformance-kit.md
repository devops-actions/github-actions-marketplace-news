---
title: "Agent Plugins conformance"
date: 2027-01-01 23:48:10 +00:00
tags:
  - "Booyaka101"
  - GitHub Actions
draft: false
repo: "https://github.com/Booyaka101/agent-plugins-conformance-kit"
marketplace: "https://github.com/marketplace/actions/agent-plugins-conformance"
version: "v1.2.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "This GitHub Action is a conformance test suite designed to verify the compliance of Agent Plugins 1.0.0 and 1.1.0 client loaders against a comprehensive set of fixtures, including both 1.0.0 and 1.1.0 versions with shared and dedicated fixtures. The action generates load reports for conformant clients and compares them against the corpus to ensure accuracy. It is primarily focused on testing client behavior rather than package validation."
---


Version updated for **https://github.com/Booyaka101/agent-plugins-conformance-kit** to version **v1.2.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-plugins-conformance) to find the latest changes.

## Action Summary

This GitHub Action is a conformance test suite designed to verify the compliance of Agent Plugins 1.0.0 and 1.1.0 client loaders against a comprehensive set of fixtures, including both 1.0.0 and 1.1.0 versions with shared and dedicated fixtures. The action generates load reports for conformant clients and compares them against the corpus to ensure accuracy. It is primarily focused on testing client behavior rather than package validation.

## What's Changed

Adds first-class `--spec 1.0.0|1.1.0` conformance support (default `1.0.0`) covering the published Agent Plugins 1.1.0 specification and portable `hooks.json` loading rules.

Changes:
- Added `rules.1.1.0.json` (99 rules, exported as `agent-plugins-conformance-kit/rules.1.1.0.json`) verified verbatim against `spec/1.1.0.md`, including the 1.1.0 manifest metadata fields, fatal `extensions` validation, and portable `hooks.json` rules (§4.1, §7.3.1, §7.3.2, §10.1).
- Wired `--spec 1.0.0|1.1.0` across `apconform run`, `list`, `rules`, `verify`, `show`, `explain`, the library API (`loadRules`, `loadCorpus`, `runSuite`), and the composite GitHub Action (`spec` input). Unknown `--spec` values exit with code 2 before running any adapter.
- Parameterized staging for the 130 shared fixtures so canonical `$schema` identifiers rewrite from `1.0.0` to `1.1.0` in a temp directory without duplicating unchanged trees. Pinned the 3 `extensions` fixtures whose expected verdict changed in 1.1.0 to `specVersions: ["1.0.0"]`, and added 20 dedicated 1.1.0 fixtures covering canonical 1.1.0 schemas, cross-version alignment, fatal `extensions`, and portable `hooks.json` loading and failure isolation.
- Extended `report.schema.json`, `src/report.ts`, `src/diff.ts`, and `src/verify.ts` with optional `loaded.hooks` and `hooks.json` / `hooks.json#<event>` skipped entries. Existing 1.0.0 adapters omitting `loaded.hooks` remain valid.
- Stamped the selected `specVersion` into JSON reports, JUnit XML, and baselines, and rejected comparing a baseline from a different spec version before launching adapters.
- Extended `npm run verify:sources` to verify both `spec/1.0.0.md` and `spec/1.1.0.md` plus all five live JSON schemas (`1.0.0` plugin/mcp and `1.1.0` plugin/mcp/hooks).
- Updated `ADAPTERS.md` and `README.md`, replacing the outdated note that 1.1.0 schemas return 404.

Full PR: https://github.com/Booyaka101/agent-plugins-conformance-kit/pull/7

