---
title: "lights-out test-integrity"
date: 2027-01-02 00:28:50 +00:00
tags:
  - "nicolaguglielmi"
  - GitHub Actions
draft: false
repo: "https://github.com/nicolaguglielmi/test-integrity"
marketplace: "https://github.com/marketplace/actions/lights-out-test-integrity"
version: "v1.3.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action checks that a pull request does not weaken existing tests (by deleting test files, fewer assertions, adding skips or only markers) and ensures all mutants on changed lines are killed. It automates this process by running tests-weakening followed by mutation testing on the affected lines. The action is part of the Lights-Out safety system for AI coding agents and runs on Linux runners. It provides a concise summary in the form of a line that indicates whether the checks passed or failed, along with evidence and links to further details."
---


Version updated for **https://github.com/nicolaguglielmi/test-integrity** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lights-out-test-integrity) to find the latest changes.

## Action Summary

This GitHub Action checks that a pull request does not weaken existing tests (by deleting test files, fewer assertions, adding skips or only markers) and ensures all mutants on changed lines are killed. It automates this process by running tests-weakening followed by mutation testing on the affected lines. The action is part of the Lights-Out safety system for AI coding agents and runs on Linux runners. It provides a concise summary in the form of a line that indicates whether the checks passed or failed, along with evidence and links to further details.

## What's Changed

One GO or NO-GO check on a pull request, at lights-out v1.3.0.

```yaml
  - uses: nicolaguglielmi/test-integrity@v1.3.0
```

The changes are in [lights-out 1.3.0](https://github.com/nicolaguglielmi/lights-out/releases/tag/v1.3.0). Apache-2.0.

