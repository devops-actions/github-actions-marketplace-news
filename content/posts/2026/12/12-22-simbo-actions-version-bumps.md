---
title: Version Bumps
date: 2026-12-12 22:52:00 +00:00
tags:
  - simbo-actions
  - GitHub Actions
draft: false
repo: https://github.com/simbo-actions/version-bumps
marketplace: https://github.com/marketplace/actions/version-bumps
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `Version Bumps` automates the process of identifying and tagging packages whose versions have changed since a specified Git reference. It compares package versions in `package.json` files, generates tags based on a provided template, and outputs these tags for use in release workflows. The action is useful for ensuring that packages are correctly versioned and tagged during release processes, especially in monorepos where multiple packages are managed together.
---


Version updated for **https://github.com/simbo-actions/version-bumps** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/version-bumps) to find the latest changes.

## Action Summary

The GitHub Action `Version Bumps` automates the process of identifying and tagging packages whose versions have changed since a specified Git reference. It compares package versions in `package.json` files, generates tags based on a provided template, and outputs these tags for use in release workflows. The action is useful for ensuring that packages are correctly versioned and tagged during release processes, especially in monorepos where multiple packages are managed together.

## What's Changed

### Major Changes

- b96c413: Find the packages whose version changed against a Git ref, and build
  their release tags by a tag template.

  - Finds the workspaces of a monorepo, optionally with its root package, or the
    single package of a repository.
  - Compares with any revision, for example `HEAD` after a bump in the working
    tree or `HEAD~1` after a merged version commit; new packages count as
    bumped.
  - Builds the tags with the template of `parse-release-tag` and outputs them
    ready for `signed-commit`, together with the bumped packages as JSON,
    including the prerelease ID for choosing an npm dist-tag.
  - Fails on lowered versions, duplicate tags, prereleases unless allowed, and,
    unless `fail-on-none` is `false`, when nothing is bumped; the job summary
    shows the bumps or the error.

