---
title: "DiffSlice PR Stack Plan"
date: 2027-01-02 09:08:17 +00:00
tags:
  - "byd3n1z"
  - GitHub Actions
draft: false
repo: "https://github.com/byd3n1z/diffslice"
marketplace: "https://github.com/marketplace/actions/diffslice-pr-stack-plan"
version: "v0.5.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "DiffSlice automates the process of breaking down large pull requests into smaller, independent changes. It helps reviewers focus on specific parts of a feature by creating local branches for each step, ensuring that each change can be reviewed and tested independently. The tool provides a plan to inspect changes without creating branches, which aids in verifying the final Git tree before publication."
---


Version updated for **https://github.com/byd3n1z/diffslice** to version **v0.5.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/diffslice-pr-stack-plan) to find the latest changes.

## Action Summary

DiffSlice automates the process of breaking down large pull requests into smaller, independent changes. It helps reviewers focus on specific parts of a feature by creating local branches for each step, ensuring that each change can be reviewed and tested independently. The tool provides a plan to inspect changes without creating branches, which aids in verifying the final Git tree before publication.

## What's Changed

DiffSlice splits a large diff into smaller Git branches for review. **v0.5.1 is the first packaged release in the 0.5 series.** If you're upgrading from 0.4.x, start here.

### Plan and review a stack

Compare splitting strategies before creating branches. Save a plan, inspect why changes belong together, and share an offline HTML report. For a feature branch based on `main`, try the following from your repository.

```sh
diffslice plan main..HEAD --strategy review --save-plan ../review.json
diffslice report --from-plan ../review.json --format html --output ../review.html
```

### What's new since 0.4.x

- **Planning** — Compare balanced, review and compact strategies. Use ownership rules to keep changes within team boundaries.
- **Verification** — See which checks ran on each layer. A static plan or partial check no longer counts as a clean compiler result.
- **Stack updates** — Route separate edits in one file to different layers with `absorb`. Preview branch changes and use guarded local undo.
- **Automation** — Export Markdown or HTML reports and use `check` for machine-readable policy decisions.

### Fixes in 0.5.1

- The Windows demo preserves Unicode output when stdout is redirected through a CP1252 pipe.
- Parallel checks use distinct worktree names and coordinate Git registry updates. Cleanup failures include Git's error message.

### Upgrade and downloads

Keep a copy of older plans, run `diffslice stack status` before changing an existing stack, and preview cleanup with `diffslice clean --dry-run`. See the [upgrade notes](https://github.com/byd3n1z/diffslice/blob/v0.5.1/CHANGELOG.md#upgrade-from-04x).

Choose the archive for Linux x86-64, Windows x86-64, macOS Apple Silicon or macOS Intel. Verify it against `SHA256SUMS.txt` before installing.

[Documentation](https://github.com/byd3n1z/diffslice/blob/v0.5.1/README.md) · [Full changelog](https://github.com/byd3n1z/diffslice/compare/v0.4.0...v0.5.1)


