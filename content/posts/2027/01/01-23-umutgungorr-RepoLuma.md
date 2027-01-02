---
title: "RepoLuma npm Lockfile Review"
date: 2027-01-01 23:22:22 +00:00
tags:
  - "umutgungorr"
  - GitHub Actions
draft: false
repo: "https://github.com/umutgungorr/RepoLuma"
marketplace: "https://github.com/marketplace/actions/repoluma-npm-lockfile-review"
version: "v0.4.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "**RepoLuma GitHub Action Summary:**\n\nRepoLuma is a tool that helps developers review changes to npm dependencies, specifically focusing on new or modified packages marked with `hasInstallScript` in the `package.json`. The action compares committed lockfiles against the current branch and lists any new or changed dependencies with install scripts. This ensures that developers are aware of any setup scripts that might run before approving a pull request, helping maintain better dependency management practices."
---


Version updated for **https://github.com/umutgungorr/RepoLuma** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/repoluma-npm-lockfile-review) to find the latest changes.

## Action Summary

**RepoLuma GitHub Action Summary:**

RepoLuma is a tool that helps developers review changes to npm dependencies, specifically focusing on new or modified packages marked with `hasInstallScript` in the `package.json`. The action compares committed lockfiles against the current branch and lists any new or changed dependencies with install scripts. This ensures that developers are aware of any setup scripts that might run before approving a pull request, helping maintain better dependency management practices.

## What's Changed

## A clearer npm lockfile summary

- See packages that gained an install script first.
- Review changes to package download hosts and integrity values at an unchanged package version. The summary shows hostnames and package paths. Full URLs and hashes stay out of the report.
- See how many installed package paths are new, how many versions changed by patch, minor or major, and whether the lockfile format changed.

The Action reads two committed lockfiles and writes a GitHub Actions summary.

- [Preview a comparison in your browser](https://umutgungorr.github.io/RepoLuma/lockfile.html)
- [Copy the v0.4.0 workflow](https://github.com/umutgungorr/RepoLuma/blob/main/examples/npm-lockfile-review.yml)
- [Setup and configuration](https://github.com/umutgungorr/RepoLuma/blob/main/examples/npm-lockfile-review.md)

