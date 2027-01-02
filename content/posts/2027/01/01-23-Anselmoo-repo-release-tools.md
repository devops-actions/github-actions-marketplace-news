---
title: "repo-release-tools policy checks"
date: 2027-01-01 23:51:45 +00:00
tags:
  - "Anselmoo"
  - GitHub Actions
draft: false
repo: "https://github.com/Anselmoo/repo-release-tools"
marketplace: "https://github.com/marketplace/actions/repo-release-tools-policy-checks"
version: "v2.3.0"
dependentsNumber: "9"
actionType: "Composite"
actionSummary: "`repo-release-tools` automates release policy checks and ensures that pull requests and pushes adhere to predefined standards, such as branch naming conventions and Conventional Commits. It integrates with GitHub Actions for CI policies and offers a local Python package for automated workflows. The tool supports validating changelogs and can ensure a clean working tree before releases."
---


Version updated for **https://github.com/Anselmoo/repo-release-tools** to version **v2.3.0**.

- This action is used across all versions by **9** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/repo-release-tools-policy-checks) to find the latest changes.

## Action Summary

`repo-release-tools` automates release policy checks and ensures that pull requests and pushes adhere to predefined standards, such as branch naming conventions and Conventional Commits. It integrates with GitHub Actions for CI policies and offers a local Python package for automated workflows. The tool supports validating changelogs and can ensure a clean working tree before releases.

## What's Changed

### Added
- **publish**: keep the file list and search rules in a private rules_file
- **publish**: publish a finished tree that was reviewed with publish-snapshot --tree
- **publish**: ask for approval of every changed file with require_approval_for_changes

### Changed
- **publish**: a finished tree always needs an approval, because its message and identity are new, and approvals of `--tree` reviews recorded by 2.2 may no longer count

### Fixed
- **publish**: show a waiting tree on the review page and keep approvals after a publish
- **publish**: close ways past the review of a finished tree and the rules file

