---
title: specprism check
date: 2026-12-30 00:17:27 +00:00
tags:
  - yamaceay
  - GitHub Actions
draft: false
repo: https://github.com/yamaceay/specprism
marketplace: https://github.com/marketplace/actions/specprism-check
version: v0.13.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  specprism reads API specifications and code into a single tree structure, compares two versions, records changes with explanations, and fails CI on unexplained breaking changes. It supports structural comparisons instead of textual diffs, understands team-specific knowledge through annotations, checks spec ↔️ code drift, and works with various sources including OpenAPI, Python, JSON Schema, and custom trees.
---


Version updated for **https://github.com/yamaceay/specprism** to version **v0.13.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/specprism-check) to find the latest changes.

## Action Summary

specprism reads API specifications and code into a single tree structure, compares two versions, records changes with explanations, and fails CI on unexplained breaking changes. It supports structural comparisons instead of textual diffs, understands team-specific knowledge through annotations, checks spec ↔️ code drift, and works with various sources including OpenAPI, Python, JSON Schema, and custom trees.

## What's Changed

Release pull request: #86

Install: `uv tool install specprism==0.13.0` ([PyPI](https://pypi.org/project/specprism/0.13.0/))

### Added

- `specprism init --fastapi app.main:app` sets up a FastAPI app: an export
  script that writes the app's OpenAPI document, and a project that reads
  it. With `--spec openapi.yaml`, it also writes drift checks: the committed
  spec and the export must have the same endpoints, parameters, status
  codes and schemas, with the same constraints.
- `check` and `diff` take `--export CMD`, a command that writes generated
  sources. It runs in the working tree and in a temporary checkout of a git
  `--base`, so an export that isn't committed can still be compared across
  revisions. It runs only when passed explicitly, never from
  `specprism.yaml` or the MCP server. (ADR 0009)
- The GitHub Action takes an `export` input that does the same.
- The `drop_ref_siblings` canonicalization switch drops keys next to a
  `$ref` in Swagger 2.0 and OpenAPI 3.0 specs, which those versions say are
  ignored (3.1 keeps them). It is off in every profile: tools read those
  keys, and a converter that drops them is a change worth seeing.

### Fixed

- Removing the last component of a kind (so the whole `requestBodies` or
  `schemas` group goes) was breaking, though removing any one component is
  info: a component is on the wire only where something refers to it, and
  each use is judged where it is. The group now follows its components.
  Removing all endpoints, webhooks or tags stays breaking.

Upgrading: nothing changes for existing projects; `--export`, `init
--fastapi`, the Action's `export` input and `drop_ref_siblings` are new and
used only when given. A spec whose last component of a kind is removed
now reports that as info, like the removal of each component.


