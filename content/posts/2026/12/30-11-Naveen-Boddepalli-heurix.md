---
title: Heurix check
date: 2026-12-30 11:07:19 +00:00
tags:
  - Naveen-Boddepalli
  - GitHub Actions
draft: false
repo: https://github.com/Naveen-Boddepalli/heurix
marketplace: https://github.com/marketplace/actions/heurix-check
version: v1.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Heurix** is a GitHub Action that scans codebases to detect drift and security issues using an offline-capable, deterministic approach. It automates the generation of CI/CD workflows and updates them automatically if drift occurs. The action supports Python 3.10+ and works on Ubuntu and macOS runners, but not Windows.
---


Version updated for **https://github.com/Naveen-Boddepalli/heurix** to version **v1.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/heurix-check) to find the latest changes.

## Action Summary

**Heurix** is a GitHub Action that scans codebases to detect drift and security issues using an offline-capable, deterministic approach. It automates the generation of CI/CD workflows and updates them automatically if drift occurs. The action supports Python 3.10+ and works on Ubuntu and macOS runners, but not Windows.

## What's Changed

Heurix 1.1.0 has a much smaller default install and generates CI that fits real projects better.

## Before you upgrade

- **New installs print plain text.** For styled output, install `heurix[rich]`. For styling and arrow-key menus, install `heurix[interactive]`. Commands, flags, exit codes and JSON fields keep their meanings.
- **Custom templates need an extra.** If your repository has its own templates in `.heurix/templates/` or `[engine] templates_dir`, install `heurix[templates]`. The GitHub Action and Docker image already include it.
- **The Docker image has no `bash`.** It is now based on Alpine and has `sh`.
- **Generated jobs may change.** Run `hx generate --dry-run --diff` to review the changes before you apply them.

## Smaller install

- The default install is about 1.5 MB, down from about 8 MB.
- The Docker image downloads about 26 MB, down from about 78 MB.

## Fewer jobs that can't work

- **Python versions:** `ubuntu-latest` is now Ubuntu 26.04, which has no Python 3.9 or older. Generated jobs leave those versions out. uv projects, custom runners and versions set in `.heurix.toml` keep them.
- **Folders that aren't projects:** sample folders, C files beside Go code and folders that can't build on their own no longer get jobs.
- **Tests that don't exist:** placeholder `test` scripts and standalone scripts named like `test.py` are no longer run as test suites.
- **Playwright:** projects that use `@playwright/test` only to launch browsers from another test runner no longer get an E2E job.
- **Services:** two Compose services that share a port no longer produce a job that can't start.

## Better setup

- **Python:** CI installs test requirements files and packages described in `setup.cfg`, and no longer picks unrelated extras.
- **`setup.py` packages:** CI installs the test extra when it is declared in `setup.cfg`.
- **Angular with Karma:** tests run once in headless Chrome. Before, `ng test` kept watching until the job timed out.
- **Yarn 2 and later:** jobs run `corepack enable` first.
- **Vitest browser mode:** the test job installs the browsers it needs.
- **`node:test`:** standalone suites without a `package.json` now get a job.

## Safer merges and checks

- `hx generate` no longer changes a hand-written job because one of its step names looks like a Heurix step.
- `hx check` gives fewer false reports for locked actions and for folders that mix languages.
- `hx generate` also warns about actions missing from `actions.lock` when it creates a workflow the lockfile already lists.
- A mistake in a custom template prints a clear error instead of a Python traceback.
- `hx` no longer crashes when its output isn't UTF-8, such as redirected output on Windows.

See the [changelog](https://github.com/Naveen-Boddepalli/heurix/blob/v1.1.0/CHANGELOG.md) for every change.

**Full Changelog**: https://github.com/Naveen-Boddepalli/heurix/compare/v1.0.0...v1.1.0

