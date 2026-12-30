---
title: GTR - Go Test Report
date: 2026-12-30 10:56:16 +00:00
tags:
  - soulteary
  - GitHub Actions
draft: false
repo: https://github.com/soulteary/go-test-report-action
marketplace: https://github.com/marketplace/actions/gtr-go-test-report
version: v1.1.4
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action runs Go tests once and generates a deterministic report including test statistics, coverage metrics, SVG badges, JSON files, and a job summary. It supports various coverage modes and thresholds, and provides options for enforcements and in-repo write-backs. The action is designed to be lightweight and self-contained, producing no noisy diffs or additional repository traffic when committing report artifacts.
---


Version updated for **https://github.com/soulteary/go-test-report-action** to version **v1.1.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gtr-go-test-report) to find the latest changes.

## Action Summary

This GitHub Action runs Go tests once and generates a deterministic report including test statistics, coverage metrics, SVG badges, JSON files, and a job summary. It supports various coverage modes and thresholds, and provides options for enforcements and in-repo write-backs. The action is designed to be lightweight and self-contained, producing no noisy diffs or additional repository traffic when committing report artifacts.

## What's Changed

## Release highlights

### Fixed
- Clean up temporary files after installing a release and support unauthenticated
  downloads with macOS Bash 3.2.

### Changed
- Build the CLI with Go 1.27.5 and `golang.org/x/tools` v0.54.0. The action
  continues to use the target project's Go version when running tests.
- Update CI to golangci-lint-action v10.0.0, golangci-lint v2.16.0 and
  govulncheck v1.11.0. Sign release assets with cosign v3.1.7.

## What's Changed
* chore(actions): bump the github-actions group with 2 updates by @dependabot[bot] in https://github.com/soulteary/go-test-report-action/pull/18
* chore(actions): bump soulteary/goreportcard-action from 1.1.4 to 1.1.7 in the github-actions group by @dependabot[bot] in https://github.com/soulteary/go-test-report-action/pull/19
* chore(actions): bump sigstore/cosign-installer from 4.1.2 to 4.1.3 in the github-actions group by @dependabot[bot] in https://github.com/soulteary/go-test-report-action/pull/20
* chore(deps): refresh runtime and CI dependencies by @soulteary in https://github.com/soulteary/go-test-report-action/pull/21
* chore(deps): prepare v1.1.4 with Go 1.27.5 and updated CI tools by @soulteary in https://github.com/soulteary/go-test-report-action/pull/24


**Full Changelog**: https://github.com/soulteary/go-test-report-action/compare/v1.1.3...v1.1.4
