---
title: not-just-x check
date: 2026-12-31 10:29:47 +00:00
tags:
  - farrashaykar
  - GitHub Actions
draft: false
repo: https://github.com/farrashaykar/not-just-x
marketplace: https://github.com/marketplace/actions/not-just-x-check
version: v0.31.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action `not-just-x` automates text formatting and optimization tasks, including anti-slop and humanization, across various languages. It solves problems related to maintaining readability, reducing cognitive load, and improving the quality of text output by leveraging natural language processing (NLP) techniques. The action supports multiple programming languages and provides a variety of interfaces for integration into different development environments and tools.
---


Version updated for **https://github.com/farrashaykar/not-just-x** to version **v0.31.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/not-just-x-check) to find the latest changes.

## Action Summary

The GitHub Action `not-just-x` automates text formatting and optimization tasks, including anti-slop and humanization, across various languages. It solves problems related to maintaining readability, reducing cognitive load, and improving the quality of text output by leveraging natural language processing (NLP) techniques. The action supports multiple programming languages and provides a variety of interfaces for integration into different development environments and tools.

## What's Changed

### Added
- Update-script CLI hardening: `update.mjs` now exports a dependency-injectable `main`, and `tests/update.test.mjs` covers version, check failure, JSON, up-to-date and ahead messages, git pull success/failure and release download success/version-mismatch cleanup. Unit suite is 372 tests; six READMEs, `docs/AUDIT.md` and `docs/ROADMAP.md` updated.
- Third UI data source: `zulip-en` and `zulip-id` add 100 short English and 100 Indonesian UI strings each from Zulip's Indonesian translation catalogue (Apache-2.0, pinned commit `1476eb0`), pairing English keys with non-empty Indonesian values under the same filtering and spread rules as Hoppscotch and Jitsi. `data/README.md`, `tools/fetch-data.mjs`, `tests/data.test.mjs`, `data/CHECKSUMS.sha256`, weights and `docs/evidence.md` updated; UI evidence now covers three products and shareable texts hold 1,794 English and 2,577 Indonesian human rows, with held-out AUC 0.804 English and 0.919 Indonesian. The classifier experiment README notes its earlier 4,260-row snapshot.
- Live playground on GitHub Pages: `.github/workflows/pages.yml` publishes `playground/` to https://farrashaykar.github.io/not-just-x/ on changes to `playground/**` or the workflow; six READMEs link the live page and note the offline copy, and `docs/ROADMAP.md` and `docs/ARCHITECTURE.md` record the deployment. Pages uses workflow builds and the first deployment is live.

### Changed
- English and Indonesian UI corpus counts, held-out AUC and caveats synced across six READMEs, `data/README.md`, `docs/evidence.md`, `docs/BENCHMARKS.md`, `docs/AUDIT.md`, `docs/ROADMAP.md` and `docs/DATASETS.md`; weights and the playground engine were regenerated.

Full changelog: https://github.com/farrashaykar/not-just-x/blob/main/CHANGELOG.md

