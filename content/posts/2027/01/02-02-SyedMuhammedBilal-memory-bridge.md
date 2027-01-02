---
title: "Memory Bridge Lint"
date: 2027-01-02 02:24:46 +00:00
tags:
  - "SyedMuhammedBilal"
  - GitHub Actions
draft: false
repo: "https://github.com/SyedMuhammedBilal/memory-bridge"
marketplace: "https://github.com/marketplace/actions/memory-bridge-lint"
version: "v0.5.1"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "`memory-bridge` is a versatile open-source tool designed to facilitate seamless interoperability between various agent memory formats (Claude Code, Cursor, Codex, etc.) by converting, comparing, syncing, and linting memory files through a standardized schema. It helps agents maintain consistency in their data storage methods, ensuring that dates, categories, and provenance are preserved during the migration process."
---


Version updated for **https://github.com/SyedMuhammedBilal/memory-bridge** to version **v0.5.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/memory-bridge-lint) to find the latest changes.

## Action Summary

`memory-bridge` is a versatile open-source tool designed to facilitate seamless interoperability between various agent memory formats (Claude Code, Cursor, Codex, etc.) by converting, comparing, syncing, and linting memory files through a standardized schema. It helps agents maintain consistency in their data storage methods, ensuring that dates, categories, and provenance are preserved during the migration process.

## What's Changed

### Fixed
- Eliminate lint false positives on monorepo workspace scripts, subpackage-relative and doc-relative paths, GitHub `owner/repo` slugs, branch prefixes, bare extensions, scheme-less URLs, and negated/removed-path clauses (#34)
- Skip generic `README.md` files during directory scans while preserving direct-file targeting (#34)
