---
title: Set up nvda-addon-testkit
date: 2026-12-30 00:16:46 +00:00
tags:
  - ZirekHQ
  - GitHub Actions
draft: false
repo: https://github.com/ZirekHQ/nvda-addon-testkit
marketplace: https://github.com/marketplace/actions/set-up-nvda-addon-testkit
version: v2.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `nvda-addon-testkit` GitHub Action automates the end-to-end testing of NVDA add-ons by running them within a disposable portable NVDA instance in CI. It allows developers to test their add-ons' logic against a real NVDA environment, addressing issues related to installation, registration, and behavior inside NVDA itself. The action provides fixtures like `nvda`, `addon_bundle`, and `addon_under_test` for testing purposes.
---


Version updated for **https://github.com/ZirekHQ/nvda-addon-testkit** to version **v2.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/set-up-nvda-addon-testkit) to find the latest changes.

## Action Summary

The `nvda-addon-testkit` GitHub Action automates the end-to-end testing of NVDA add-ons by running them within a disposable portable NVDA instance in CI. It allows developers to test their add-ons' logic against a real NVDA environment, addressing issues related to installation, registration, and behavior inside NVDA itself. The action provides fixtures like `nvda`, `addon_bundle`, and `addon_under_test` for testing purposes.

## What's Changed

## What's Changed
* fix(ci): call project-sync.yaml, the shared workflow's current name by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/70
* chore(deps): update zizmorcore/zizmor-action action to v0.7.1 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/71
* docs: point the action examples at v2 by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/72
* chore(deps): update dependency ruff to v0.17.0 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/73
* ci: hold Python at 3.14 until its dependencies ship 3.15 wheels by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/75
* chore(deps): update actions/create-github-app-token action to v3.3.0 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/74
* fix(deps): bump certifi past PYSEC-2026-4320 by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/77
* chore(deps): update zirekhq/.github digest to aeeb653 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/76
* chore(deps): update dependency ruff to v0.17.1 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/78
* chore(deps): update zizmorcore/zizmor-action action to v0.8.0 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/79
* chore(deps): lock file maintenance by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/80
* chore(deps): update pypa/gh-action-pypi-publish digest to 7245906 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/81
* chore(deps): update actions/setup-python digest to 6d4fd22 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/82
* chore(deps): update dependency ruff to v0.17.2 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/83
* chore(deps): update zirekhq/.github digest to cc39352 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/84
* chore(deps): update zirekhq/.github digest to d1a9afb by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/85
* chore(deps): lock file maintenance by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/86
* chore(deps): update dependency ruff to v0.17.3 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/87
* chore(deps): update zizmorcore/zizmor-action action to v0.8.1 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/88
* chore(deps): pin zirekhq/.github workflows to v1.0.0 by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/89
* chore(deps): update non-major dependencies by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/90
* chore(deps): lock file maintenance by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/91
* chore: use slash-form stale label in stale workflow by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/92
* chore: name status/stale in the stale message by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/93
* chore(deps): update dependency ruff to v0.17.4 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/94
* chore(deps): update zirekhq/.github action to v1.0.1 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/95
* chore(deps): lock file maintenance by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/97
* chore(deps): update non-major dependencies by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/96
* chore(deps): update zizmorcore/zizmor-action action to v0.9.0 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/98
* chore(deps): lock file maintenance by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/99
* chore(deps): update non-major dependencies by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/100
* chore(deps): lock file maintenance by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/101
* chore(deps): update zirekhq/.github action to v1.1.0 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/102
* chore(deps): update zirekhq/.github action to v1.2.2 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/104
* ci(project-sync): pin the reusable workflow to v1.3.0 NO_ISSUE by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/105
* chore(deps): update zirekhq/.github action to v1.3.0 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/106
* docs: add AGENTS.md agent guide NO_ISSUE by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/107
* docs: drop the trailer rule from CONTRIBUTING.md NO_ISSUE by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/108
* chore(deps): update zirekhq/.github action to v1.4.1 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/110
* ci: scan fork PRs automatically with the shared Sonar workflows by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/109
* chore(deps): update zirekhq/.github action to v1.4.2 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/112
* chore: drop the Serena ignore entry NO_ISSUE by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/113
* chore(deps): update zizmorcore/zizmor-action action to v0.9.2 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/114
* chore(deps): lock file maintenance by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/115
* docs: align AGENTS.md git rules NO_ISSUE by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/116
* chore(deps): update zirekhq/.github action to v1.5.0 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/117
* docs: point to the org rules and run the org policy check NO_ISSUE by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/118
* ci: check the org rules list NO_ISSUE by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/119
* chore(deps): update zirekhq/.github action to v1.6.0 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/121
* ci: pin the org policy workflow to v1.6.0 NO_ISSUE by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/120
* chore(deps): update dependency ruff to v0.17.7 by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/122
* chore: enable language plugins for Claude Code NO_ISSUE by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/124
* chore(deps): lock file maintenance by @renovate[bot] in https://github.com/ZirekHQ/nvda-addon-testkit/pull/123
* fix: retry a config read that another thread interrupts (#126) by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/127
* ci: gate zizmor findings on every PR, forks included (#103) by @austek in https://github.com/ZirekHQ/nvda-addon-testkit/pull/128


**Full Changelog**: https://github.com/ZirekHQ/nvda-addon-testkit/compare/v2.0.0...v2.0.1
