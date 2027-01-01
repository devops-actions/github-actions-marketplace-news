---
title: repo-release-tools policy checks
date: 2027-01-01 02:20:50 +00:00
tags:
  - Anselmoo
  - GitHub Actions
draft: false
repo: https://github.com/Anselmoo/repo-release-tools
marketplace: https://github.com/marketplace/actions/repo-release-tools-policy-checks
version: v2.2.0
dependentsNumber: "8"
actionType: Composite
actionSummary: |
  `repo-release-tools` automates and enforces release policies in repositories by validating branch names, Conventional Commit subjects, and changelog policy. It helps maintain consistent coding standards and ensures that the working tree is clean before releases, thereby improving code quality and reducing errors during the release process.
---


Version updated for **https://github.com/Anselmoo/repo-release-tools** to version **v2.2.0**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/repo-release-tools-policy-checks) to find the latest changes.

## Action Summary

`repo-release-tools` automates and enforces release policies in repositories by validating branch names, Conventional Commit subjects, and changelog policy. It helps maintain consistent coding standards and ensures that the working tree is clean before releases, thereby improving code quality and reducing errors during the release process.

## What's Changed

### Added
- **publish**: add `include` to a publish target, so that a new file stays private until it is named
- **publish**: add `history = "keep"`, which adds a commit to the mirror instead of replacing its history and names the source commit in a trailer
- **publish**: review a finished tree or a single commit with `publish-review --tree` and `--commit`, and approve single files with `--file`
- **publish**: search archives, notebooks, images and PDF files with the content rules
- **release**: compare the SHA-256 of built files with the index in `rrt release verify --dist`
- **release**: add `--require` to `rrt release verify-dist`, which fails when a wheel, sdist or bundle is missing
- **release**: read upcoming releases and pipelines from GitLab in `rrt release preflight`
- **release**: add `tag_spelling` to name a pre-release tag `v1.2.0rc1` or `v1.2.0-rc.1`
- **ci-version**: number development versions by commit time with `--dev-number commit-time`
- **tree**: filter the shown tree with `--only` and `--exclude`
- **version**: add `citation_cff`, `codemeta_json` and `zenodo_json` targets, which change version and date

### Changed
- **bump**: run `uv lock` instead of `uv lock -U` by default, so a bump no longer upgrades dependencies
- **bump**: write `package.json` and `Cargo.toml` in the SemVer spelling, unless `ci_format` is `pep440`
- **tree**: `rrt-hooks lock-merge` refuses a missing or old merge base, because deleted paths came back without it
- **publish**: approvals recorded by 2.1 no longer count, because the digest covers more

### Fixed
- **bump**: write `0.2.0a3` instead of `0.2.0-alpha.3` when `version_scheme` is `pep440`
- **publish**: leave the snapshot commit out of `rrt git backport-from-target`

