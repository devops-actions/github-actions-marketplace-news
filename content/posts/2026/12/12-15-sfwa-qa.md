---
title: SFWA Embedded QA
date: 2026-12-12 15:05:07 +00:00
tags:
  - sfwa
  - GitHub Actions
draft: false
repo: https://github.com/sfwa/qa
marketplace: https://github.com/marketplace/actions/sfwa-embedded-qa
version: v0.4.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the centralized verification of embedded C and C++ libraries across multiple repositories. It provides a standardized approach to ensure **100% region/line/branch/MC/DC coverage**, bidirectional requirements traceability, static analysis, zero-heap & call-graph stack budgets, bare-metal Cortex-M QEMU tests, DO-178C / FAA AC 20-148 pre-qualification packaging, and live status badges. The action uses a `.sfwa-qa.toml` manifest to declare project-specific inputs and calls the embedded QA workflow locally or in GitHub Actions, reducing duplication of coverage scripts, configurations, and CI YAML across repositories.
---


Version updated for **https://github.com/sfwa/qa** to version **v0.4.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sfwa-embedded-qa) to find the latest changes.

## Action Summary

This GitHub Action automates the centralized verification of embedded C and C++ libraries across multiple repositories. It provides a standardized approach to ensure **100% region/line/branch/MC/DC coverage**, bidirectional requirements traceability, static analysis, zero-heap & call-graph stack budgets, bare-metal Cortex-M QEMU tests, DO-178C / FAA AC 20-148 pre-qualification packaging, and live status badges. The action uses a `.sfwa-qa.toml` manifest to declare project-specific inputs and calls the embedded QA workflow locally or in GitHub Actions, reducing duplication of coverage scripts, configurations, and CI YAML across repositories.

## What's Changed

## Highlights

`sfwa/qa` v0.4.0 ties each QA decision to the source revision, build inputs and tests that produced it. The CLI, reusable workflows, scorecard and badges now share the same verification rules.

- **Coverage and coupling.** Coverage replay checks compiler inputs and dependencies. Coupling uses the original live Clang build. Instrumentation checks cover project code while allowing excluded third-party sources.
- **Test evidence.** Empty and entirely skipped test runs fail. Traceability checks link requirements to passing test cases, and `merge-matrix` combines results across platforms and configurations.
- **Embedded checks.** Resource checks flag unbounded stack paths and missing measurements. Static analysis checks analyzer completion and source coverage. DO-332 checks conditional compilation against the selected coverage results.
- **Reproducible packages.** `verify-package` checks the evidence, scorecard inputs and file inventory in a downloaded archive or expanded package. Replacing a package preserves the previous output if verification fails.

## Upgrading from v0.3.0

1. Update action and reusable workflow references to `v0.4.0`. Keep `schema_version = 1`, run `sfwa-qa validate` and review `coverage.defines`, which now affect compilation.
2. [Regenerate and review coverage baselines](https://github.com/sfwa/qa/blob/v0.4.0/docs/coverage.md#upgrade-an-existing-project) for counting rules 3. Coverage percentages can change even when your source has stayed the same.
3. Rebuild evidence from a clean commit. Run coupling before removing each Clang coverage build, and link `host-tests` results to `trace`. Supply an issue tracker export through `opr_file` for strict A-8.3 scoring.
4. [Verify the downloaded package](https://github.com/sfwa/qa/blob/v0.4.0/docs/evidence.md#generate-and-verify-a-package). Keep the hidden `.sfwa-qdp-manifest` file with expanded packages.

[Full migration checklist](https://github.com/sfwa/qa/blob/v0.4.0/CHANGELOG.md) · [Changes since v0.3.0](https://github.com/sfwa/qa/compare/v0.3.0...v0.4.0)

## Verified toolchain for linux/amd64 and linux/arm64

```text
ghcr.io/sfwa/qa-toolchain:0.4.0@sha256:2a8d0eb3adbd6ef4f66df70dfa988b9249fbc3c7025fbbfc4196975c53a35abc
```

Both architectures passed the version and build context checks. The Docker build context SHA-256 is `96d75bce0701b10b8175fe2ddf5729676735096021fbe17f1db89b2102b3ed61`.

