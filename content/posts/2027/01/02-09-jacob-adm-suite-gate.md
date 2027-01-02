---
title: "suite-gate"
date: 2027-01-02 09:42:47 +00:00
tags:
  - "jacob-adm"
  - GitHub Actions
draft: false
repo: "https://github.com/jacob-adm/suite-gate"
marketplace: "https://github.com/marketplace/actions/suite-gate"
version: "v0.15.1"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "**Summary:** Suite-gate is an automation tool designed to integrate multiple git-based security checks into a single audit process. It centralizes findings from various tools, providing a unified format and verification mechanism. This helps in quickly identifying potential issues across different aspects of the codebase before code review, improving efficiency and reducing manual effort in maintaining security standards."
---


Version updated for **https://github.com/jacob-adm/suite-gate** to version **v0.15.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/suite-gate) to find the latest changes.

## Action Summary

**Summary:** Suite-gate is an automation tool designed to integrate multiple git-based security checks into a single audit process. It centralizes findings from various tools, providing a unified format and verification mechanism. This helps in quickly identifying potential issues across different aspects of the codebase before code review, improving efficiency and reducing manual effort in maintaining security standards.

## What's Changed

```sh
pip install --upgrade 'suite-gate[all]'
```

## Faster

The Action and the `all` extra install [git-overlap 0.9.1](https://github.com/jacob-adm/git-overlap/releases/tag/v0.9.1), which makes the gate's overlap check much faster in repositories with many branches. Verdicts and findings do not change.

`suite-gate gate` on a synthetic repository with 200 other branches, 3 runs each on macOS:

| git-overlap | Median |
|:--|--:|
| 0.9.0 | 14.23 s |
| 0.9.1 | 1.60 s |

## Documentation

The gate diagram now names every path that starts trust-path: workflows under `.github/workflows/`, `.gitea/workflows/` and `.forgejo/workflows/`, and an `action.yml` or `action.yaml` in any folder. The gate already worked this way.

## What changes for you

- If you install the audit tools yourself, upgrade git-overlap to 0.9.1 to get the faster check. The minimum version is still 0.7.0.
- If your workflow pins the Action to a commit, move it to this version.
- The built-in rules files are unchanged, still version 2.

