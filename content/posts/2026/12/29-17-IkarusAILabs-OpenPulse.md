---
title: OpenPulse dependency intelligence
date: 2026-12-29 17:14:59 +00:00
tags:
  - IkarusAILabs
  - GitHub Actions
draft: false
repo: https://github.com/IkarusAILabs/OpenPulse
marketplace: https://github.com/marketplace/actions/openpulse-dependency-intelligence
version: v0.27.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  OpenPulse is a tool that produces evidence to help organizations understand and validate their dependencies. It checks packages before they are added or upgraded, looking at factors like malicious package records, registry existence, build provenance, and reputation indicators. This helps identify potential security risks early on. The tool works with AI coding agents, `openpulse trust`, and can be integrated into CI/CD pipelines to automate dependency verification.
---


Version updated for **https://github.com/IkarusAILabs/OpenPulse** to version **v0.27.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/openpulse-dependency-intelligence) to find the latest changes.

## Action Summary

OpenPulse is a tool that produces evidence to help organizations understand and validate their dependencies. It checks packages before they are added or upgraded, looking at factors like malicious package records, registry existence, build provenance, and reputation indicators. This helps identify potential security risks early on. The tool works with AI coding agents, `openpulse trust`, and can be integrated into CI/CD pipelines to automate dependency verification.

## What's Changed


A security release. `openpulse gate` passed two kinds of dependency file without reading their packages. No evidence-contract version change.

**Who is affected:** anyone who gates requirements files with hashes, or `pnpm-lock.yaml` files that OpenPulse cannot read. A package on the policy's blocklist passed too. After upgrading, run the gate again on those files, without a base.

### Upgrading from v0.27.0

v0.27.1 was prepared but never published, so this release also contains its fixes. `openpulse gate` can fail on a lockfile that passed in v0.27.0:

- **Edited hashes are checked in every npm and PyPI lockfile it reads.** v0.27.0 did not check them in `uv.lock`, `Pipfile.lock`, `pnpm-lock.yaml`, `yarn.lock` or npm v1 lockfiles, and could miss one in a package that npm installs at several paths.
- **A removed hash fails the gate** when there is a base to compare with. Moving from Yarn Classic to Berry removes every hash OpenPulse can check, so that change fails once.
- **`pylock.toml` is refused.** It was read as a file without packages, so it passed.
- **`bun.lock` is read.**

After upgrading, run the gate once without `--base-ref` on the lockfiles you have already merged. Details are under 0.27.1 in the [changelog](https://github.com/IkarusAILabs/OpenPulse/blob/v0.27.2/CHANGELOG.md).

### Security

- **`openpulse gate` no longer passes a requirements file with hashes unread.** A pin with `--hash` options, on one line or continued with a backslash (what `pip-compile --generate-hashes` writes), was listed as "not checked" and the gate passed, even for a blocklisted package. Requirement lines are now read the way pip reads them, in every command.
- **`openpulse gate` refuses a lockfile it cannot read (exit 2).** A broken `pnpm-lock.yaml`, or one with an unsupported version, was read as a list of container images: no packages, so a pass. A file with a lockfile's name is now read only as a lockfile, and other YAML that is not an image list, such as a Compose file, is refused.

  **Upgrade notes:** gates on hashed requirements files check those packages for the first time, so they can fail. A change from a lockfile OpenPulse cannot read to one it can fails too, because there is no readable base to compare with: gate that change once without a base.

### Added

- **`pnpm-lock.yaml` version 13.0 is read**, the format newer pnpm releases can write: JSON with trailing commas, often after a YAML document for pnpm itself. OpenPulse refused the whole file with a message about a tab character. Its dependencies, workspace members and digests are now read, and `openpulse gate` checks those digests as it does for versions 6.0 and 9.0. A file that repeats a key, or gives one package two different `integrity` values, is refused.
- **pnpm, Bun and Yarn Berry monorepos can inspect COMPLETE** ([#457](https://github.com/IkarusAILabs/OpenPulse/issues/457)). `check --github-repo` counts the `package.json` of a workspace member as covered when a lockfile that was read names its directory, as it already did for npm. A member the lockfile does not name still makes coverage PARTIAL, and so does every member under Yarn v1, whose lockfile names none.

  **Upgrade note:** coverage of such repositories can go from PARTIAL to COMPLETE, so `--fail-on-partial` can pass where it failed. The dependencies that are checked do not change.

### Fixed

- **The pre-commit hook runs on every npm and PyPI lockfile the gate reads** ([#456](https://github.com/IkarusAILabs/OpenPulse/issues/456)). A commit that changed only `Pipfile.lock`, `pnpm-lock.yaml`, `yarn.lock` or `bun.lock` did not start it, so an edited hash was not checked until CI.

  **Upgrade note:** the hook runs on more commits once you update its `rev`, so it can stop a commit that passed before.

- **A `go.sum` no longer makes every Go repository PARTIAL** ([#454](https://github.com/IkarusAILabs/OpenPulse/issues/454)). OpenPulse tried to read it as a TOML lockfile and failed. `check --github-repo` now counts it as covered by the `go.mod` beside it when that has `go 1.17` or later, which lists indirect modules too. Coverage stays PARTIAL, with a clear reason, when the `go` line is older or missing, when a `replace` names another module, or when there is no `go.mod` beside it. No line of `go.sum` is read as a dependency.
- **A command given a `go.sum` as a lockfile points to `go.mod`** instead of showing a TOML error.

  **Upgrade note:** coverage of many Go repositories goes from PARTIAL to COMPLETE, so `--fail-on-partial` can pass where it failed. The dependencies that are checked do not change.

- **A `package-lock.json` that cannot be read no longer covers its workspace members.** Coverage was PARTIAL already, but the members were not listed as not inspected.


