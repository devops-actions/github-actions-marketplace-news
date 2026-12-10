---
title: Environment/Output Setter
date: 2026-12-10 07:13:20 +00:00
tags:
  - somaz94
  - GitHub Actions
draft: false
repo: https://github.com/somaz94/env-output-setter
marketplace: https://github.com/marketplace/actions/environment-output-setter
version: v1.9.1
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  The GitHub Environment/Output Setter action is designed to set multiple key-value pairs in both `$GITHUB_ENV` and `$GITHUB_OUTPUT`, which can be used by other steps in a workflow. It provides features for value transformation, masking sensitive values, JSON support, grouping variables with prefixes, retry mechanisms, and debug mode. The action simplifies the management of environment variables and outputs in GitHub Actions workflows.
---


Version updated for **https://github.com/somaz94/env-output-setter** to version **v1.9.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/environment-output-setter) to find the latest changes.

## Action Summary

The GitHub Environment/Output Setter action is designed to set multiple key-value pairs in both `$GITHUB_ENV` and `$GITHUB_OUTPUT`, which can be used by other steps in a workflow. It provides features for value transformation, masking sensitive values, JSON support, grouping variables with prefixes, retry mechanisms, and debug mode. The action simplifies the management of environment variables and outputs in GitHub Actions workflows.

## What's Changed


### Bug Fixes
- pin the runtime alpine image instead of latest by @somaz94

### Build
- bump golang in the docker-minor group (#17) by @dependabot[bot] in #17
- build and test with Go 1.27 from go.mod by @somaz94

### CI/CD
- skip release-triggered runs on the image-seeding dispatch by @somaz94
- drop the dead issue-close trigger from changelog generation by @somaz94
- retry mirror pushes on transient remote failures by @somaz94
- correct the image-seeding comment in the release workflow by @somaz94
- trim redundant comments in gitlab-mirror workflow by @somaz94
- correct stale image-seeding comments by @somaz94
- ignore actionlint errors for outputs the action names at runtime by @somaz94
- deduplicate identical commit lines in release notes by @somaz94

### Chore
- trim boilerplate comments in repo config by @somaz94
- correct the TARGETARCH comment in the Dockerfile by @somaz94
- bump the action image to v1.9.1 by @somaz94

**Full Changelog**: https://github.com/somaz94/env-output-setter/compare/v1.9.0...v1.9.1

