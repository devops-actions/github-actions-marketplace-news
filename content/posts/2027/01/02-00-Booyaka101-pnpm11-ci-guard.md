---
title: "pnpm11-ci-guard"
date: 2027-01-02 00:34:34 +00:00
tags:
  - "Booyaka101"
  - GitHub Actions
draft: false
repo: "https://github.com/Booyaka101/pnpm11-ci-guard"
marketplace: "https://github.com/marketplace/actions/pnpm11-ci-guard"
version: "v1.8.0"
dependentsNumber: "0"
actionType: "Node"
nodeVersion: "24"
actionSummary: "`pnpm11-ci-guard` is a GitHub Action and an `npx` CLI that automates the migration of pnpm v10 to v11 configurations in Dockerfiles and CI workflows, including handling the v12.28 to v13 readiness changes. It checks for and fixes specific migration issues such as prefixed overrides, removed environment variables and CLI flags, unscoped npmrc/auth keys, discontinued `@pnpm/exe` references, and provides SARIF output for GitHub Code Scanning. The action also supports opt-in binary checks for verifying the pnpm version used in the workflow."
---


Version updated for **https://github.com/Booyaka101/pnpm11-ci-guard** to version **v1.8.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pnpm11-ci-guard) to find the latest changes.

## Action Summary

`pnpm11-ci-guard` is a GitHub Action and an `npx` CLI that automates the migration of pnpm v10 to v11 configurations in Dockerfiles and CI workflows, including handling the v12.28 to v13 readiness changes. It checks for and fixes specific migration issues such as prefixed overrides, removed environment variables and CLI flags, unscoped npmrc/auth keys, discontinued `@pnpm/exe` references, and provides SARIF output for GitHub Code Scanning. The action also supports opt-in binary checks for verifying the pnpm version used in the workflow.

## What's Changed

## What's Changed

- **GitHub Action `sarif-file` and `verify-with` inputs plus `sarif` output (`action.yml`, `src/action-main.js`, `dist/action.js`):** Workflows can write SARIF 2.1.0 directly for GitHub Code Scanning (creating parent directories and writing before setting a non-zero exit code so `if: always()` `upload-sarif` steps find the file on failure), consume the `sarif` step output, and run opt-in read-only `pnpm config list --json` differential checks via `verify-with`.
- **New rule `pnpm13-docker-global-virtual-store` (FAIL on pnpm `>=13` pins, WARN otherwise):** Stage-aware detection for multi-stage Dockerfiles that install with pnpm in an earlier stage and `COPY --from=<stage>` a `node_modules` directory into a runtime stage without `virtualStoreType: project`, `nodeLinker: hoisted`, `symlink: false`, an equivalent `ENV`/`ARG`/inline/CLI override, or a copy from a `pnpm deploy` target directory. Deprecated/removed `enableGlobalVirtualStore: false` is not exempted. Registered in `src/findings.js`, `src/sarif.js`, and CLI `--help`.
- **pnpm `12.31.0 / 13.0.0-alpha` workspace settings snapshot (`src/pnpm-settings.js`):** Updated `SNAPSHOT_DATE` to `2026-12-25` and `SNAPSHOT_PNPM_VERSION` to `12.31.0 / 13.0.0-alpha`, with regression coverage confirming `permissions.unused: prune`, `patchedDependencies.unused: prune`, and global `tools.github.mirror` produce zero false positives.
- **Bundle refresh:** Rebuilt committed `dist/action.js` (347.8 kB) with `js-yaml` 5.6.1 from #22.

Full Changelog: https://github.com/Booyaka101/pnpm11-ci-guard/compare/v1.7.1...v1.8.0

