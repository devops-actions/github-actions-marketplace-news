---
title: Swift Package Release
date: 2026-12-29 10:06:19 +00:00
tags:
  - dblock
  - GitHub Actions
draft: false
repo: https://github.com/dblock/swift-package-release
marketplace: https://github.com/marketplace/actions/swift-package-release
version: 0.3.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The Swift Package Release action automates the process of releasing Swift packages from GitHub Actions. It dates and updates version references in `CHANGELOG.md`, commits, tags, pushes, and creates a GitHub Release. This approach ensures that releases are based on validated Git checks and provides clear release notes. The action supports different changelog formats and offers dry runs to ensure readiness before publishing the release.
---


Version updated for **https://github.com/dblock/swift-package-release** to version **0.3.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/swift-package-release) to find the latest changes.

## Action Summary

The Swift Package Release action automates the process of releasing Swift packages from GitHub Actions. It dates and updates version references in `CHANGELOG.md`, commits, tags, pushes, and creates a GitHub Release. This approach ensures that releases are based on validated Git checks and provides clear release notes. The action supports different changelog formats and offers dry runs to ensure readiness before publishing the release.

## What's Changed

- [#26](https://github.com/dblock/swift-package-release/pull/26): Added the `container` destination and `containers`, to push images the build attached to the release to OCI registries, logging in with the GitHub token only to `ghcr.io`, and `spr containers` to publish what a registry lacks - [@dblock](https://github.com/dblock).
- [#27](https://github.com/dblock/swift-package-release/pull/27): Give the README the same layout as the other Releases as Code libraries and link to them, and point agents to the conventions they share - [@dblock](https://github.com/dblock).
- [#28](https://github.com/dblock/swift-package-release/pull/28): Added the Keep a Changelog format, and made `automatic`, which detects it or Intridea from the headings, the default `changelog-format`. A changelog with headings of both formats now needs `changelog-format`. - [@dblock](https://github.com/dblock).
- [#29](https://github.com/dblock/swift-package-release/pull/29): Running a release again after it failed past its tag now finishes it, and a push that sends nothing undoes its tag and release commit. `ReleaseHost` has a new `assetNames(tag:)`, which a custom host with assets must implement. - [@dblock](https://github.com/dblock).
- [#30](https://github.com/dblock/swift-package-release/pull/30): Added `spr preflight`. It and every release check push access and, on GitHub Actions, the repository rules before anything changes. Releases and dry runs now need push access, and on GitHub Actions a `GH_TOKEN`. - [@dblock](https://github.com/dblock).
- [#32](https://github.com/dblock/swift-package-release/pull/32): A dry run now runs the `validation` and package commands on an unsigned release commit in a temporary worktree, and the reusable workflow has a `dry-run` input. - [@dblock](https://github.com/dblock).
- [#33](https://github.com/dblock/swift-package-release/pull/33): A release waits for the Swift Package Index to show it, bounded by `verification-attempts` and `verification-delay-seconds`, and tells `success-command` in `SPR_VERIFICATION`. - [@dblock](https://github.com/dblock).
- [#34](https://github.com/dblock/swift-package-release/pull/34): `MarkdownSection` edits one section of a Markdown file from Swift. - [@dblock](https://github.com/dblock).
- [#35](https://github.com/dblock/swift-package-release/pull/35): The release date is today in UTC, no longer in the local time zone, and `timezone` in `spr.json` chooses another zone. - [@dblock](https://github.com/dblock).
- [#36](https://github.com/dblock/swift-package-release/pull/36): The `git-user-name` and `git-user-email` inputs of the reusable workflow set who authors the release commits and tags. - [@dblock](https://github.com/dblock).
- [#37](https://github.com/dblock/swift-package-release/pull/37): `"next-version": "disabled"` in `spr.json` leaves the package at the released version, without a next development commit. - [@dblock](https://github.com/dblock).
- [#38](https://github.com/dblock/swift-package-release/pull/38): `floating-tags` in `spr.json` moves tags such as `v1` and `v1.2` to each release - [@dblock](https://github.com/dblock).
- [#39](https://github.com/dblock/swift-package-release/pull/39): The repository is a composite action too, to release from a job of your own, with a `dry-run` input - [@dblock](https://github.com/dblock).
- [#40](https://github.com/dblock/swift-package-release/pull/40): `LifecycleHooks` runs Swift code around the release steps, from an executable that calls `CLI.run` - [@dblock](https://github.com/dblock).
- [#41](https://github.com/dblock/swift-package-release/pull/41): The `SwiftPackageReleaseTesting` library releases a throwaway project with simulated services, to test a release setup - [@dblock](https://github.com/dblock).
- [#42](https://github.com/dblock/swift-package-release/pull/42): Simplify the documentation, and keep only what is particular to Swift in DESIGN - [@dblock](https://github.com/dblock).
- [#43](https://github.com/dblock/swift-package-release/pull/43): Breaking: renamed inputs, the `--directory` flag, `spr.json` keys, environment variables, the `standard` workflow, `Configuration` properties, and Swift types to the common names of the Releases as Code libraries. See [Upgrading](UPGRADING.md). - [@dblock](https://github.com/dblock).
- [#45](https://github.com/dblock/swift-package-release/pull/45): Running a release again now corrects a GitHub Release that is wrongly marked as a prerelease or as the latest release. `success-command` and `failure-command` get `SPR_NEXT_VERSION` and `SPR_CHANNEL`, and build and package commands get `SOURCE_DATE_EPOCH`. The reusable workflow and the action run `spr preflight` first. A new version is now compared with the releases in the history of the branch, and the semantic workflow no longer starts a next version by default. See [Upgrading](UPGRADING.md). - [@dblock](https://github.com/dblock).
- [#46](https://github.com/dblock/swift-package-release/pull/46): A release that the separate `spr preflight` step of the reusable workflow or the action stops now runs `failure-command`, once. Added `spr release --phase preflight` - [@dblock](https://github.com/dblock).
- [#47](https://github.com/dblock/swift-package-release/pull/47): A build of a prerelease channel is now compared with the stable releases of its branch only, so a manual prerelease no longer blocks it, and an older commit builds when its next release is higher. The check also sees a release tagged after the checkout fetched its tags. See [Upgrading](UPGRADING.md). - [@dblock](https://github.com/dblock).
- [#49](https://github.com/dblock/swift-package-release/pull/49): `spr` no longer waits tens of milliseconds after each command on macOS, and CI runs faster - [@dblock](https://github.com/dblock).
- [#50](https://github.com/dblock/swift-package-release/pull/50): Retry GitHub Release creation while GitHub does not see the pushed tag, and let a rerun from the source commit finish a release whose release commit is pushed - [@dblock](https://github.com/dblock).
