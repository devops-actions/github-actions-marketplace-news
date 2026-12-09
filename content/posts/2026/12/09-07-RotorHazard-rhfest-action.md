---
title: RHFest Action
date: 2026-12-09 07:04:57 +00:00
tags:
  - RotorHazard
  - GitHub Actions
draft: false
repo: https://github.com/RotorHazard/rhfest-action
marketplace: https://github.com/marketplace/actions/rhfest-action
version: v3.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  RHFest is a GitHub Action, pre-commit hook, and standalone CLI that validates RotorHazard plugin structure, `manifest.json`, and Python source. It checks for errors in plugin layout, manifest parsing, and Python code, providing warnings on RHAPI compatibility and LED effects. The native Action supports Ubuntu-hosted environments and Python 3.12+, using uv for isolation and dependency resolution.
---


Version updated for **https://github.com/RotorHazard/rhfest-action** to version **v3.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rhfest-action) to find the latest changes.

## Action Summary

RHFest is a GitHub Action, pre-commit hook, and standalone CLI that validates RotorHazard plugin structure, `manifest.json`, and Python source. It checks for errors in plugin layout, manifest parsing, and Python code, providing warnings on RHAPI compatibility and LED effects. The native Action supports Ubuntu-hosted environments and Python 3.12+, using uv for isolation and dependency resolution.

## What's Changed

## What's changed

### Added

- Added `RH003` warnings when statically resolved public RHAPI members require a newer API than the plugin's declared `required_rhapi_version`.
- Added `RH004` warnings for call arguments that are incompatible with the known signatures at the declared API version, including newer parameters on existing methods.
- Added `RH005` warnings for explicitly deprecated members and support for reviewed removal notices. Checks use the declared minimum API by default, preserving legitimate support for older RotorHazard versions.
- Added explicit RotorHazard target selection for `RH005` through `--target`, `RHFEST_TARGET`, and the Action's `target` input.
- Added `RH006` warnings for resolved `time.sleep` and `gevent.sleep` calls directly inside statically registered LED effect handlers, with guidance to use `effect_delay`.
- Added a bundled RHAPI catalog covering official stable releases, prereleases, and pinned development snapshots. Validation remains offline and does not execute plugin or upstream source code.
- Added weekly draft PRs for reviewed catalog updates. Catalog changes are delivered with regular RHFest releases.

The new rules report warnings without failing validation and support the existing `select` and `ignore` controls. Dynamic or uncertain cases remain outside their documented analysis scope; passing these checks does not certify complete runtime compatibility.

_To receive a notification on new releases, click on **Watch** > **Custom** > **Releases** on the top._

## ✨ New features

- #390 Add offline RHAPI compatibility rules and weekly catalog draft PRs @klaasnicolaas
- #392 Add offline RH004 warnings for incompatible RHAPI call arguments @klaasnicolaas
- #393 Add offline RH005 warnings for verified API lifecycle changes @klaasnicolaas
- #394 Add RH006 warnings for sleeps in registered LED effect handlers @klaasnicolaas

## 🧰 Maintenance

- #343 ci: adopt Label Blueprint v1.0.0 @klaasnicolaas
- #371 Fix Renovate Python base version prerelease filtering @klaasnicolaas

## ⬆️ Dependency updates

<details>
<summary>42 changes</summary>

- #341 ⬆️ Update dependency pytest to v9.1.1 @[renovate[bot]](https://github.com/apps/renovate)
- #344 ⬆️ Lock file maintenance @[renovate[bot]](https://github.com/apps/renovate)
- #345 ⬆️ Update klaasnicolaas/action-label-blueprint action to v1.1.0 @[renovate[bot]](https://github.com/apps/renovate)
- #346 ⬆️ Update dependency ruff to v0.16.6 @[renovate[bot]](https://github.com/apps/renovate)
- #347 ⬆️ Update dependency ruff to v0.16.7 @[renovate[bot]](https://github.com/apps/renovate)
- #349 ⬆️ Lock file maintenance @[renovate[bot]](https://github.com/apps/renovate)
- #348 ⬆️ Update astral-sh/setup-uv action to v10.1.0 @[renovate[bot]](https://github.com/apps/renovate)
- #350 ⬆️ Update docker/build-push-action action to v7.4.0 @[renovate[bot]](https://github.com/apps/renovate)
- #351 ⬆️ Update docker/setup-buildx-action action to v4.4.0 @[renovate[bot]](https://github.com/apps/renovate)
- #352 ⬆️ Update dependency ruff to v0.16.8 @[renovate[bot]](https://github.com/apps/renovate)
- #353 ⬆️ Update docker/setup-buildx-action action to v4.4.1 @[renovate[bot]](https://github.com/apps/renovate)
- #354 ⬆️ Lock file maintenance @[renovate[bot]](https://github.com/apps/renovate)
- #355 ⬆️ Update astral-sh/setup-uv action to v10.2.0 @[renovate[bot]](https://github.com/apps/renovate)
- #356 ⬆️ Update dependency ruff to v0.16.9 @[renovate[bot]](https://github.com/apps/renovate)
- #357 ⬆️ Lock file maintenance @[renovate[bot]](https://github.com/apps/renovate)
- #358 ⬆️ Update dependency ruff to v0.16.10 @[renovate[bot]](https://github.com/apps/renovate)
- #359 ⬆️ Update release-drafter/release-drafter action to v7.9.0 @[renovate[bot]](https://github.com/apps/renovate)
- #360 ⬆️ Update release-drafter/release-drafter action to v7.10.0 @[renovate[bot]](https://github.com/apps/renovate)
- #361 ⬆️ Update astral-sh/setup-uv action to v10.3.0 @[renovate[bot]](https://github.com/apps/renovate)
- #362 ⬆️ Update dependency ruff to v0.17.0 @[renovate[bot]](https://github.com/apps/renovate)
- #363 ⬆️ Update dependency pre-commit to v4.7.0 @[renovate[bot]](https://github.com/apps/renovate)
- #366 ⬆️ Update dependency ruff to v0.17.1 @[renovate[bot]](https://github.com/apps/renovate)
- #367 ⬆️ Lock file maintenance @[renovate[bot]](https://github.com/apps/renovate)
- #368 ⬆️ Update astral-sh/setup-uv action to v10.3.1 @[renovate[bot]](https://github.com/apps/renovate)
- #369 ⬆️ Update astral-sh/setup-uv action to v10.3.2 @[renovate[bot]](https://github.com/apps/renovate)
- #370 ⬆️ Update dependency ruff to v0.17.2 @[renovate[bot]](https://github.com/apps/renovate)
- #364 ⬆️ Update python Docker tag to v3.15 @[renovate[bot]](https://github.com/apps/renovate)
- #372 ⬆️ Update docker/login-action action to v4.7.0 @[renovate[bot]](https://github.com/apps/renovate)
- #373 ⬆️ Lock file maintenance @[renovate[bot]](https://github.com/apps/renovate)
- #374 ⬆️ Update dependency ruff to v0.17.3 @[renovate[bot]](https://github.com/apps/renovate)
- #375 ⬆️ Update dependency pytest to v9.2.0 @[renovate[bot]](https://github.com/apps/renovate)
- #376 ⬆️ Update astral-sh/setup-uv action to v10.3.3 @[renovate[bot]](https://github.com/apps/renovate)
- #377 ⬆️ Lock file maintenance @[renovate[bot]](https://github.com/apps/renovate)
- #378 ⬆️ Update dependency ruff to v0.17.4 @[renovate[bot]](https://github.com/apps/renovate)
- #379 ⬆️ Update docker/login-action action to v4.8.0 @[renovate[bot]](https://github.com/apps/renovate)
- #380 ⬆️ Lock file maintenance @[renovate[bot]](https://github.com/apps/renovate)
- #381 ⬆️ Update dependency ruff to v0.17.5 @[renovate[bot]](https://github.com/apps/renovate)
- #382 ⬆️ Update release-drafter/release-drafter action to v7.11.0 @[renovate[bot]](https://github.com/apps/renovate)
- #383 ⬆️ Lock file maintenance @[renovate[bot]](https://github.com/apps/renovate)
- #384 ⬆️ Update dependency ruff to v0.17.6 @[renovate[bot]](https://github.com/apps/renovate)
- #385 ⬆️ Update astral-sh/setup-uv action to v10.4.0 @[renovate[bot]](https://github.com/apps/renovate)
- #391 ⬆️ Update dependency filelock to v4.3.0 [SECURITY] @[renovate[bot]](https://github.com/apps/renovate)
</details>

**Full Changelog**: https://github.com/RotorHazard/rhfest-action/compare/v3.2.3...v3.3.0

