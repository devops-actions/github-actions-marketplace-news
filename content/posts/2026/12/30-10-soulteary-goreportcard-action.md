---
title: Go Report Card Badge
date: 2026-12-30 10:52:49 +00:00
tags:
  - soulteary
  - GitHub Actions
draft: false
repo: https://github.com/soulteary/goreportcard-action
marketplace: https://github.com/marketplace/actions/go-report-card-badge
version: v1.1.8
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the generation of a Go project's quality report card and updates it as an SVG badge in the repository. It performs checks such as `gofmt`, `go vet`, `gocyclo`, `ineffassign`, `misspell` and a license check, providing an overall grade for the project and committing the badge back into the repository.
---


Version updated for **https://github.com/soulteary/goreportcard-action** to version **v1.1.8**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/go-report-card-badge) to find the latest changes.

## Action Summary

This GitHub Action automates the generation of a Go project's quality report card and updates it as an SVG badge in the repository. It performs checks such as `gofmt`, `go vet`, `gocyclo`, `ineffassign`, `misspell` and a license check, providing an overall grade for the project and committing the badge back into the repository.

## What's Changed

## Release highlights

### Fixed
- Keep generated definitions available to `go vet` and resolve package diagnostics relative to the project under review.

### Changed
- Build with Go 1.27.5, `golang.org/x/mod` v0.44.0 and `golang.org/x/tools` v0.54.0.
- Remove the unused `gometalinter` binary from release archives. CI now installs the same tools pinned in `go.mod` as the release build.
- Update golangci-lint to v2.16.0, its Action to v10.0.0, govulncheck to v1.11.0 and cosign to v3.1.7.

## What's Changed
* chore(actions): bump sigstore/cosign-installer from 4.1.2 to 4.1.3 in the github-actions group by @dependabot[bot] in https://github.com/soulteary/goreportcard-action/pull/20
* chore(actions): bump actions/setup-go from 7.0.0 to 7.1.0 in the github-actions group by @dependabot[bot] in https://github.com/soulteary/goreportcard-action/pull/21
* chore(deps): update analysis tools and remove unused gometalinter by @soulteary in https://github.com/soulteary/goreportcard-action/pull/22
* Preserve generated definitions during go vet by @soulteary in https://github.com/soulteary/goreportcard-action/pull/23
* chore(deps): prepare v1.1.8 with Go 1.27.5 and updated CI tools by @soulteary in https://github.com/soulteary/goreportcard-action/pull/25


**Full Changelog**: https://github.com/soulteary/goreportcard-action/compare/v1.1.7...v1.1.8
