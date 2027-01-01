---
title: Freeze PR links
date: 2027-01-01 02:01:57 +00:00
tags:
  - michen00
  - GitHub Actions
draft: false
repo: https://github.com/michen00/freeze-pr-links
marketplace: https://github.com/marketplace/actions/freeze-pr-links
version: v0.2.0
dependentsNumber: "7"
actionType: Composite
actionSummary: |
  This GitHub Action updates pull request links to point directly to the commit SHA rather than a deleted branch. It automatically handles merged PRs and can also freeze open PRs when manually triggered if they were closed without merging. The action requires `bash`, `jq`, and `gh` on runners, sets up Python 3.13 for editing PRs, and supports inputs to specify the pull request and include unmerged PRs in manual runs.
---


Version updated for **https://github.com/michen00/freeze-pr-links** to version **v0.2.0**.

- This action is used across all versions by **7** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/freeze-pr-links) to find the latest changes.

## Action Summary

This GitHub Action updates pull request links to point directly to the commit SHA rather than a deleted branch. It automatically handles merged PRs and can also freeze open PRs when manually triggered if they were closed without merging. The action requires `bash`, `jq`, and `gh` on runners, sets up Python 3.13 for editing PRs, and supports inputs to specify the pull request and include unmerged PRs in manual runs.

## What's Changed


### ✨ Features

- freeze unmerged pull requests on request ([#106](https://github.com/michen00/freeze-pr-links/issues/106)) - ([5b919c5](https://github.com/michen00/freeze-pr-links/commit/5b919c503bda7cdd8f9633cfa65bea5dce159d20)) - [@michen00](https://github.com/michen00)

### 👥 Contributors

- [@michen00](https://github.com/michen00) | [Michael I Chen](mailto:michen00.github@gmail.com)


