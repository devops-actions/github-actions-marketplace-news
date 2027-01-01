---
title: Expose Android app version
date: 2027-01-01 01:46:13 +00:00
tags:
  - maiow
  - GitHub Actions
draft: false
repo: https://github.com/maiow/expose-android-version
marketplace: https://github.com/marketplace/actions/expose-android-app-version
version: v1.1.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action extracts the version name and version code from an Android app's `build.gradle.kts` file and exposes them as environment variables and step outputs. It allows you to automate version management in your CI/CD pipelines by making the version information easily accessible without needing to manually check it in commit messages or other files.
---


Version updated for **https://github.com/maiow/expose-android-version** to version **v1.1.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/expose-android-app-version) to find the latest changes.

## Action Summary

This GitHub Action extracts the version name and version code from an Android app's `build.gradle.kts` file and exposes them as environment variables and step outputs. It allows you to automate version management in your CI/CD pipelines by making the version information easily accessible without needing to manually check it in commit messages or other files.

## What's Changed

### What's New in v1.1.0
- Added step outputs (`version_code` and `version_name`) via `$GITHUB_OUTPUT` alongside environment variables (`$GITHUB_ENV`).
- Added optional `GRADLE_FILE` input to support multi-module Android projects.
- Removed temporary workspace files and enforced strict Bash error handling (`set -euo pipefail`).
