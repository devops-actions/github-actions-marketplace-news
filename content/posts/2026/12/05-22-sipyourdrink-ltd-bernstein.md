---
title: Bernstein — Multi-Agent Orchestration
date: 2026-12-05 22:28:41 +00:00
tags:
  - sipyourdrink-ltd
  - GitHub Actions
draft: false
repo: https://github.com/sipyourdrink-ltd/bernstein
marketplace: https://github.com/marketplace/actions/bernstein-multi-agent-orchestration
version: v4.0.4
dependentsNumber: "7"
actionType: Composite
actionSummary: |
  Bernstein is an open-source governance layer designed to automate the management and coordination of AI agents. It helps organizations manage large-scale AI projects by providing tools for agent deployment, monitoring, and policy enforcement.
---


Version updated for **https://github.com/sipyourdrink-ltd/bernstein** to version **v4.0.4**.

- This action is used across all versions by **7** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bernstein-multi-agent-orchestration) to find the latest changes.

## Action Summary

Bernstein is an open-source governance layer designed to automate the management and coordination of AI agents. It helps organizations manage large-scale AI projects by providing tools for agent deployment, monitoring, and policy enforcement.

## What's Changed


This patch release updates application, build, and documentation dependencies. It keeps FastAPI installation compatible with the supported OpenTelemetry API range and updates the Visual Studio Code extension's locked dependencies.

## Installation and dependencies

- Limit `opentelemetry-api` to `>=1.45.1,<1.46` to keep FastAPI installations compatible. [#8280](https://github.com/sipyourdrink-ltd/bernstein/pull/8280)
- Update the Visual Studio Code extension's lockfile to `cross-spawn` 7.1.2 and `glob` 14.0.7. [#8267](https://github.com/sipyourdrink-ltd/bernstein/pull/8267)
- Update the Visual Studio Code extension's `minimatch` pin to 11.0.10. [#8283](https://github.com/sipyourdrink-ltd/bernstein/pull/8283)
- Refresh the Python lock and the requirements exports used for builds and documentation. Ruff, pytest, and Vulture keep their previous versions. [#8281](https://github.com/sipyourdrink-ltd/bernstein/pull/8281)
- Update the documentation requirements to `charset-normalizer` 3.5.3. [#8255](https://github.com/sipyourdrink-ltd/bernstein/pull/8255)
- Update `filelock` to 4.3.0 in the Python lock and the pipx requirements. [#8286](https://github.com/sipyourdrink-ltd/bernstein/pull/8286)

## Distribution packaging

Wheels built from the source distribution now include the bundled documentation role, documentation skill, and help assets. [#8288](https://github.com/sipyourdrink-ltd/bernstein/pull/8288)

## Test infrastructure

- Use a fixed synthetic identifier in the incident-corpus location test. [#8282](https://github.com/sipyourdrink-ltd/bernstein/pull/8282)

## Adapter conformance

Refresh the last-green adapter conformance table from canary receipts. The verification guide now specifies that the digest covers the canonical JSON of the nested receipt. [#8261](https://github.com/sipyourdrink-ltd/bernstein/pull/8261)

## Upgrading

On Intel Macs, the PyYAML 6.0.4 binary wheels in the lock require macOS 10.15 or later. The lock also includes the source distribution. Bernstein continues to declare Python 3.12 or later.

Thanks to @chernistry and the Dependabot and Renovate contributors.

---

## What's Changed
* fix(deps): keep OpenTelemetry API compatible with FastAPI by @chernistry in https://github.com/sipyourdrink-ltd/bernstein/pull/8280
* chore(deps): bump the npm_and_yarn group across 1 directory with 2 updates by @dependabot[bot] in https://github.com/sipyourdrink-ltd/bernstein/pull/8267
* test(ci): stabilize the incident corpus location fixture by @chernistry in https://github.com/sipyourdrink-ltd/bernstein/pull/8282
* chore(deps): bump the python-minor-and-patch group across 1 directory with 37 updates by @dependabot[bot] in https://github.com/sipyourdrink-ltd/bernstein/pull/8281
* chore(deps): bump minimatch from 11.0.8 to 11.0.10 in /packages/vscode in the npm_and_yarn group across 1 directory by @dependabot[bot] in https://github.com/sipyourdrink-ltd/bernstein/pull/8283
* chore(deps): update dependency charset-normalizer to v3.5.3 by @renovate[bot] in https://github.com/sipyourdrink-ltd/bernstein/pull/8255
* chore(deps): update dependency filelock to v4.3.0 [security] by @renovate[bot] in https://github.com/sipyourdrink-ltd/bernstein/pull/8286
* fix(packaging): include bundled templates in sdist by @chernistry in https://github.com/sipyourdrink-ltd/bernstein/pull/8288
* docs: regenerate adapter last-green table from canary receipts by @chernistry in https://github.com/sipyourdrink-ltd/bernstein/pull/8261
* chore(release): v4.0.4 by @chernistry in https://github.com/sipyourdrink-ltd/bernstein/pull/8289


**Full Changelog**: https://github.com/sipyourdrink-ltd/bernstein/compare/v4.0.3...v4.0.4

