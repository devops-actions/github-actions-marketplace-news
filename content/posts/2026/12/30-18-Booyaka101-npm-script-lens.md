---
title: npm-script-lens
date: 2026-12-30 18:00:36 +00:00
tags:
  - Booyaka101
  - GitHub Actions
draft: false
repo: https://github.com/Booyaka101/npm-script-lens
marketplace: https://github.com/marketplace/actions/npm-script-lens
version: v3.0.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The npm-script-lens GitHub Action inspects `package.json` and script declarations, ensuring they are safe to approve before allowing them to run. This tool helps developers avoid executing potentially harmful scripts during package installations on various package managers like npm, pnpm, yarn, and bun. It provides a simple CLI interface for reviewing install scripts and their security implications.
---


Version updated for **https://github.com/Booyaka101/npm-script-lens** to version **v3.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/npm-script-lens) to find the latest changes.

## Action Summary

The npm-script-lens GitHub Action inspects `package.json` and script declarations, ensuring they are safe to approve before allowing them to run. This tool helps developers avoid executing potentially harmful scripts during package installations on various package managers like npm, pnpm, yarn, and bun. It provides a simple CLI interface for reviewing install scripts and their security implications.

## What's Changed

### Breaking Changes

- **Require Node.js `>=22` (`package.json`, `ci.yml`, `README.md`):**
  Drops Node 18 and 20 (both end-of-life) to upgrade `tar` to `8.2.2`.

### Changed

- **Zero-dependency `node-tar` 8 (`src/registry.ts`, `package.json`):**
  Upgraded `tar` from `^7.5.24` to `8.2.2` (zero runtime dependencies, SLSA v1 provenance, clears all 33 open `node-tar` 7.x Dependabot alerts; locked dependency count drops from 13 to 8). Rewrote `downloadTarball()` on top of `tar.entries()`, keeping explicit `zlib.createGunzip()`, `ContiguousFile` handling, path normalization, traversal skipping, duplicate-overwrite semantics, and stream cleanup.

### Fixed

- **CodeQL alerts (7/7):**
  - Replaced single-occurrence `.replace('/', '%2f')` with `.replace(/\//g, '%2f')` in `src/trust.ts`, `src/v12gaps.ts`, `src/registry.ts`, and `src/mcp.ts`.
  - Escaped backslashes before pipes in table error cells (`src/cli.ts`).
  - Switched VS Code extension `runCli()` from `cp.exec` string concatenation to `cp.execFile` with explicit argv and passed `--path .` with `opts.cwd` (`editors/vscode/src/extension.js`).
  - Tightened URL line assertion in `test/format.test.js` to exact trimmed equality.

**Full Changelog**: https://github.com/Booyaka101/npm-script-lens/compare/v2.1.1...v3.0.0

