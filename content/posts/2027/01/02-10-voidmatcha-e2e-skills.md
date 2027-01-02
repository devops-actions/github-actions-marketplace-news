---
title: "E2E Skills static scan"
date: 2027-01-02 10:00:30 +00:00
tags:
  - "voidmatcha"
  - GitHub Actions
draft: false
repo: "https://github.com/voidmatcha/e2e-skills"
marketplace: "https://github.com/marketplace/actions/e2e-skills-static-scan"
version: "v3.14.0"
dependentsNumber: "0"
actionSummary: "E2E Skills automates the process of identifying false positives in E2E tests by analyzing test code without running it. It uses a scanner to check test coverage and detects potential issues that may cause false green results, helping developers write more reliable tests. The action is designed to be integrated into CI/CD pipelines to ensure continuous testing and quality control."
---


Version updated for **https://github.com/voidmatcha/e2e-skills** to version **v3.14.0**.

- This action is used across all versions by **0** repositories.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/e2e-skills-static-scan) to find the latest changes.

## Action Summary

E2E Skills automates the process of identifying false positives in E2E tests by analyzing test code without running it. It uses a scanner to check test coverage and detects potential issues that may cause false green results, helping developers write more reliable tests. The action is designed to be integrated into CI/CD pipelines to ensure continuous testing and quality control.

## What's Changed

- `e2e-reviewer` is now a few sentences that ask whether each test would still pass if the server did nothing. We could not show that any version finds more gaps than the same agent without it, so its effect is unconfirmed and it stays optional ([record](docs/benchmarks/reviewer-minimal-20270102.md)).
- The reviewer no longer adds P0/P1/P2 labels, marks pull request findings as introduced or pre-existing, or runs the scanner. Use `e2e-skills scan` for severity and CI, and ask for the rest in your prompt.
- The README leads with the test-authoring memo. In three small open source apps it raised detection of injected faults from 61.5% to 76.1%, almost all on error paths ([record](docs/benchmarks/memo-real-apps-20270102.md)).
- The runtime probe runner is no longer copied into the skill. It stays in the npm package as `e2e-skills-check probe`.
- Scanner fixes: the `#5a` check no longer crashes when a call omits an argument whose default is not a literal, and fewer scans end as incomplete. Hints for unresolved imports now say which files to check, and the GitHub Action compares pull request findings more strictly.

