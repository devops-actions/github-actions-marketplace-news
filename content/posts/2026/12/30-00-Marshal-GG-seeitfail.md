---
title: seeitfail
date: 2026-12-30 00:52:16 +00:00
tags:
  - Marshal-GG
  - GitHub Actions
draft: false
repo: https://github.com/Marshal-GG/seeitfail
marketplace: https://github.com/marketplace/actions/seeitfail
version: v2026.12.7
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  seeitfail is a mutation testing tool that helps ensure test coverage and accuracy by identifying failing tests in your code. It allows you to specify which test must fail when changes are made, providing detailed insights into why a test fails and ensuring no false positives occur. This tool supports various programming languages and test runners, running only the necessary tests for efficiency.
---


Version updated for **https://github.com/Marshal-GG/seeitfail** to version **v2026.12.7**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/seeitfail) to find the latest changes.

## Action Summary

seeitfail is a mutation testing tool that helps ensure test coverage and accuracy by identifying failing tests in your code. It allows you to specify which test must fail when changes are made, providing detailed insights into why a test fails and ensuring no false positives occur. This tool supports various programming languages and test runners, running only the necessary tests for efficiency.

## What's Changed

**Find weak tests, and keep a bug fix guarded.**

```sh
seeitfail suggest --cmd CMD # break the lines you changed, and list what no test notices
seeitfail from-commit SHA   # write the spec that keeps a bug fix guarded, from its commit
seeitfail restore           # put back the files a run that was killed left changed
```

- `suggest` breaks the lines you changed, one small edit at a time, and lists the edits no test noticed. It reads 14 languages.
- `from-commit` undoes a fix piece by piece, and writes a mutation for each piece its tests noticed. It reads tests for pytest, go test, cargo test, dart test, flutter test, Jest, Vitest and node --test.
- When code moved, `check` offers the mutation as it would fit now, and `check --fix` writes it into the spec.
- A skill teaches coding agents to prove that each test they write can fail: `npx skills add Marshal-GG/seeitfail`.

Everything that changed is in the [changelog](https://github.com/Marshal-GG/seeitfail/blob/main/CHANGELOG.md).

