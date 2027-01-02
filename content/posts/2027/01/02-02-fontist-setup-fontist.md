---
title: "Setup Fontist"
date: 2027-01-02 02:54:42 +00:00
tags:
  - "fontist"
  - GitHub Actions
draft: false
repo: "https://github.com/fontist/setup-fontist"
marketplace: "https://github.com/marketplace/actions/setup-fontist"
version: "v2.2.0"
dependentsNumber: "65"
actionType: "Node"
nodeVersion: "24"
actionSummary: "The setup-fontist GitHub Action installs and configures Fontist, a cross-platform font package manager, on GitHub Actions runners. It supports Ruby 3.3+ and provides features like caching installation and font installations directly through input parameters. The action works across Windows, Ubuntu, and macOS and can handle private formula repositories with GitHub token authentication."
---


Version updated for **https://github.com/fontist/setup-fontist** to version **v2.2.0**.

- This action is used across all versions by **65** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-fontist) to find the latest changes.

## Action Summary

The setup-fontist GitHub Action installs and configures Fontist, a cross-platform font package manager, on GitHub Actions runners. It supports Ruby 3.3+ and provides features like caching installation and font installations directly through input parameters. The action works across Windows, Ubuntu, and macOS and can handle private formula repositories with GitHub token authentication.

## What's Changed

## What's Changed

### Added
- `fonts` input to install fonts directly with `fontist install` (one per line, or separated by commas or semicolons).
- Unit tests for version resolution, input parsing and cache keys.
- Marketplace metadata validation (`bun run validate:action`) and workflow validation with `actionlint` and `zizmor`.
- `SECURITY.md`, `SUPPORT.md`, and `CHANGELOG.md`.
- Dependabot configuration for Bun dependencies and GitHub Actions.

### Changed
- Updated the action runtime from Node.js 20 (`using: node20`) to Node.js 24 (`using: node24`).
- Raised the minimum Ruby version from 3.2 to 3.3, matching the requirements of current Fontist dependencies (`marcel` 2.1, `git` 6.1, `parallel` 2.3).
- Updated dependencies: `@actions/cache` 6.3.0, `@actions/core` 3.0.1, `@actions/glob` 0.7.0, `@actions/tool-cache` 4.0.0, `execa` 10.2.1, `semver` 7.8.6, TypeScript 7.1.2, `@types/node` 24.x, Prettier 3.10.3.
- Pinned Bun 1.5.0 via `packageManager`; refreshed `bun.lock` and kept `package-lock.json` in sync.
- Made `dist/` builds reproducible across checkout paths and platforms; committed `dist/` is verified against a fresh build in CI.
- Modernized test and publish workflows with SHA-pinned actions, least-privilege permissions, concurrency groups, expanded runner matrices, cache hit/miss/restore coverage, `fonts` input tests, private and local mock formula repository tests, and error-path tests.
- Updated `README.md` with inputs/outputs tables, version pinning, caching behavior, private formula repositories, permissions and troubleshooting.

### Fixed
- `cache-hit` output is now set by the action.
- Installation workflow caches now save and restore the same directory, so they can be reused across jobs.
- Installation cache keys include runner architecture, runner image (`ImageOS`) and Ruby version to prevent incompatible cached gems from being restored across environments.
- `fontist-version` resolution reports invalid ranges and unmatched versions with actionable errors.
- Private formula repository tokens are masked and passed via `GIT_CONFIG_*` instead of being written to `~/.git-credentials` or `~/.gitconfig`.
- `formula-repos` parsing ignores comments and warns about malformed lines; credentials are redacted from logged URLs.
- `fontist`, `fontist repo setup` and `fontist install` failures include actionable context.
- Fixed the `action.yml` "lile" typo, invalid `value` fields on JavaScript action outputs, and updated the branding icon to `type`.

### Upgrade notes
- Self-hosted runners must support the Node.js 24 runtime (runner v2.328.0 or later; GitHub Enterprise Server 3.16 or later). No Node.js setup step is required on GitHub-hosted runners.
- Add `ruby/setup-ruby@v1` with `ruby-version: "3.3"` (or newer) before this action on runners whose default Ruby is older than 3.3, including `ubuntu-24.04` and `ubuntu-22.04`.
- Installation cache keys changed to include runner image and Ruby version; existing workflows will rebuild the cache once.

**Full Changelog**: https://github.com/fontist/setup-fontist/compare/v2.1.0...v2.2.0

