---
title: "ts7-compat-guard"
date: 2027-01-02 00:32:53 +00:00
tags:
  - "Booyaka101"
  - GitHub Actions
draft: false
repo: "https://github.com/Booyaka101/ts7-compat-guard"
marketplace: "https://github.com/marketplace/actions/ts7-compat-guard"
version: "v3.7.0"
dependentsNumber: "0"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub Action, `ts7-compat-guard`, is designed to scan your TypeScript project and determine which files will not work once you migrate from the TypeScript compiler to the native Go compiler (`tsgo`). It provides a comprehensive overview of potential compatibility issues before they occur, helping developers identify and address breaking changes before their code breaks. The action automates this process by analyzing `package.json`, `lockfiles`, `node_modules/*/package.json`, and `tsconfig.json` without parsing any source files, ensuring a fail-the-build experience if there are incompatibilities detected."
---


Version updated for **https://github.com/Booyaka101/ts7-compat-guard** to version **v3.7.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ts7-compat-guard) to find the latest changes.

## Action Summary

This GitHub Action, `ts7-compat-guard`, is designed to scan your TypeScript project and determine which files will not work once you migrate from the TypeScript compiler to the native Go compiler (`tsgo`). It provides a comprehensive overview of potential compatibility issues before they occur, helping developers identify and address breaking changes before their code breaks. The action automates this process by analyzing `package.json`, `lockfiles`, `node_modules/*/package.json`, and `tsconfig.json` without parsing any source files, ensuring a fail-the-build experience if there are incompatibilities detected.

## What's Changed

Promotes TypeScript 7.1 GA (`7.1.2`, released 2026-12-17) as the default target, adds the 7.1-gated `disableDynamicImportExtensionRewriting` tsconfig rule, refreshes the readiness ledger from live npm metadata, and exposes native `--probe` delta diagnostics in the GitHub Action.

### Highlights
- **TypeScript 7.1 GA default (`7.1.2`)**: updated `DEFAULT_TS_TARGET` in `src/core.js`, `TS71_HELP` in `src/tsconfig.js` (`announcing-typescript-7-1/`), and default-target/fix-hint strings across CLI, Action, probe, tsconfig, `scripts/tsc-probe.js`, and README.
- **`disableDynamicImportExtensionRewriting` rule**: clean on TypeScript 7.1+, `conflict` on known pre-7.1 versions (`6.x`, `7.0.x`), and `warning` when version is unknown, with exact line/column coordinates. Verified against real `tsc@6.0.3`, `tsc@7.0.2`, and `tsc@7.1.2` (`33/33` per compiler).
- **GitHub Action native `--probe` wiring**: added `probe` (default `'false'`), `probe-bin`, and `probe-baseline` inputs and `probe-status` (`'ran' | 'unavailable' | 'disabled' | 'error'`), `probe-added-count`, and `probe-resolved-count` outputs for single and recursive runs, with inline `PROBE DELTA` annotations, step summary lines, runtime crash handling, and SARIF output. Rebuilt `dist/action.js` with `3.7.0` injected.
- **Readiness ledger refreshed to `2027-01-01`**: updated `src/db.json` from `db --check`. Marked `svelte-check` as `ts7Ready: ">=4.8.0"` (`ts7Status: "supported"`, bounded peer range `^5.0.0 || ^6.0.0 || ^7.1.0`, experimental TS 7.1 content mapper support; 7.0.x remains excluded). Updated notes for `typescript-eslint` family (`8.79.0`), `@angular/compiler-cli` (`22.3.4`), `svelte-language-server` (`0.19.3`), `ts-morph` (`29.1.1`), `ts-jest` (`29.4.16`), and `ts-loader` (`10.0.1`, unbounded `>=7.1.2 || >=7.2.0-0`, left without `ts7Ready` pending manual check).

### Verification
- `npm run build` and `npm run validate:action` passed.
- `npm test`: 279 passed, 0 failed.
- `node scripts/tsc-probe.js 6.0.3 7.1.2` and `node scripts/tsc-probe.js 6.0.3 7.0.2`: `guard and tsc agree on every sample`.
- Full diff and changes: https://github.com/Booyaka101/ts7-compat-guard/pull/29

