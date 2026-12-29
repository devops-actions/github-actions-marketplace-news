---
title: Deploy Yak
date: 2026-12-29 10:56:54 +00:00
tags:
  - crashcloud
  - GitHub Actions
draft: false
repo: https://github.com/crashcloud/yak-publish
marketplace: https://github.com/marketplace/actions/deploy-yak
version: v1.1.3-beta
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `yak-publish` GitHub Action builds and publishes Rhino and Grasshopper plugins (defined by a yak specification YAML) to either the McNeel Package server or test server. It automates the packaging process, allowing for easy distribution of plugins across various platforms. The key capabilities include building cross-platform packages and publishing them to different servers, with options for testing before deployment.
---


Version updated for **https://github.com/crashcloud/yak-publish** to version **v1.1.3-beta**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/deploy-yak) to find the latest changes.

## Action Summary

The `yak-publish` GitHub Action builds and publishes Rhino and Grasshopper plugins (defined by a yak specification YAML) to either the McNeel Package server or test server. It automates the packaging process, allowing for easy distribution of plugins across various platforms. The key capabilities include building cross-platform packages and publishing them to different servers, with options for testing before deployment.

## What's Changed

- Added debugging step (ee100ce)
- Error in python setup syntax (fd425ca)
- Added explicit python step (2d1ec0a)
- Changed publish options (90808ba)
- Fix (6e047b8)
- Fixed issue (5a5d905)
- Merge pull request #1 from crashcloud/clicky/fix (4678e1d)
- Created fix (1cf15f3)
- Update action.yml (2770caf)
- Update action.yml (bb1d7e3)
