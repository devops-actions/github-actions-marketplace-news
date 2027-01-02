---
title: "Go Report Card Action"
date: 2027-01-02 09:38:31 +00:00
tags:
  - "jimschubert"
  - GitHub Actions
draft: false
repo: "https://github.com/jimschubert/goreportcard"
marketplace: "https://github.com/marketplace/actions/go-report-card-action"
version: "v0"
dependentsNumber: "0"
actionType: "Docker"
actionSummary: "This GitHub Action automates the generation of a Go Report Card, which provides a quality report on a project using checks like `gofmt`, `go vet`, and others. It solves problems by providing a self-hosted web application and CLI tool that can be used as a GitHub Action to grade repositories in CI. The key capabilities include running essential Go linting tools and generating badges for repository quality metrics."
---


Version updated for **https://github.com/jimschubert/goreportcard** to version **v0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/go-report-card-action) to find the latest changes.

## Action Summary

This GitHub Action automates the generation of a Go Report Card, which provides a quality report on a project using checks like `gofmt`, `go vet`, and others. It solves problems by providing a self-hosted web application and CLI tool that can be used as a GitHub Action to grade repositories in CI. The key capabilities include running essential Go linting tools and generating badges for repository quality metrics.

## What's Changed

## v0.4.0

### Functionality

* [8667ce6684](https://github.com/jimschubert/goreportcard/commit/8667ce6684279298f0a92758aff8eab33c6e0ade) feat: output action badge color/message, IMAGES.md ([jimschubert](https://github.com/jimschubert))
* [6e76328273](https://github.com/jimschubert/goreportcard/commit/6e76328273b09c9f804083ef3f84280fa99a4932) feat: initial github action implementation (#11) ([contributed](https://github.com/jimschubert/goreportcard/pull/11) by [jimschubert](https://github.com/jimschubert))
* [c35b3449d5](https://github.com/jimschubert/goreportcard/commit/c35b3449d56094be1203fbb77a50d52fc3eba596) feat: add markdown action reports and summary ([jimschubert](https://github.com/jimschubert))
* [f0d42d5851](https://github.com/jimschubert/goreportcard/commit/f0d42d585164791cfaddc639507aa9900824bafc) feat: add badge json output to github action ([jimschubert](https://github.com/jimschubert))
* [bd483eec33](https://github.com/jimschubert/goreportcard/commit/bd483eec33835e17ba6a86e2ed657ec6a5946afb) feat: add goreportcard-action entrypoint ([jimschubert](https://github.com/jimschubert))
* [d35ecd6106](https://github.com/jimschubert/goreportcard/commit/d35ecd6106538a723a1dacb743b31b5442daa5fd) feat: support more go package rulesets ([jimschubert](https://github.com/jimschubert))

### Fixes

* [5c1bf90d4d](https://github.com/jimschubert/goreportcard/commit/5c1bf90d4d56dd19b62529a8c1a5a5cec67c65b1) fix: keep generated files on disk for type-checking ([jimschubert](https://github.com/jimschubert))
* [c0e2d08357](https://github.com/jimschubert/goreportcard/commit/c0e2d083570f7d32bc014a1b0af4b5336f51653c) fix: action name needs to be unique ([jimschubert](https://github.com/jimschubert))
* [a651709c10](https://github.com/jimschubert/goreportcard/commit/a651709c10c25b32db4717da1c89f99754807d91) fix: skip grading dirs starting with _ or . ([jimschubert](https://github.com/jimschubert))
* [c24b6d5cbb](https://github.com/jimschubert/goreportcard/commit/c24b6d5cbb2f22920b46133024591c3ca30b1cde) fix: no exit code magic ([jimschubert](https://github.com/jimschubert))
* [d29a617076](https://github.com/jimschubert/goreportcard/commit/d29a6170769237ec9f9e74dcb9db54a225ba94b9) fix: license checks ignore .go file ext ([jimschubert](https://github.com/jimschubert))
* [7741fdefe1](https://github.com/jimschubert/goreportcard/commit/7741fdefe1c88757baefc079e7b39338950ce53a) fix: clean path before invoking delete on dir ([jimschubert](https://github.com/jimschubert))
* [72da46d81d](https://github.com/jimschubert/goreportcard/commit/72da46d81d4645e1e1b50a2f54350b95c9460b2a) fix: increase contrast on about page link ([jimschubert](https://github.com/jimschubert))
* [831df78fb8](https://github.com/jimschubert/goreportcard/commit/831df78fb81923a460907389899b9a7c09c2e1b5) fix: clean relative pathing (#9) ([contributed](https://github.com/jimschubert/goreportcard/pull/9) by [jimschubert](https://github.com/jimschubert))

### Build

* [bfb876e3e1](https://github.com/jimschubert/goreportcard/commit/bfb876e3e16bbb928000ec68f5f3c5bc14a4b725) build: add go fix to makefile ([jimschubert](https://github.com/jimschubert))
* [b792a6733b](https://github.com/jimschubert/goreportcard/commit/b792a6733b991507950d140446a41240034ca7a9) build: publish cli and action docker images ([jimschubert](https://github.com/jimschubert))
* [229f908718](https://github.com/jimschubert/goreportcard/commit/229f90871872fd9211d34804b96d1d7792db72fb) build: add Makefile fmt and snapshot tasks ([jimschubert](https://github.com/jimschubert))

### Uncategorized

* [dfcdaa4d93](https://github.com/jimschubert/goreportcard/commit/dfcdaa4d93d1c9c48fe0a495ceb7d8138409ce98) refactor(download): move repo dir helpers and use filepath.IsLocal (#10) ([contributed](https://github.com/jimschubert/goreportcard/pull/10) by [jimschubert](https://github.com/jimschubert))
* [a8825c95fe](https://github.com/jimschubert/goreportcard/commit/a8825c95fe7e75243cce0fef954e914917034baf) refactor: move badge graded styles to package ([jimschubert](https://github.com/jimschubert))

<em>For more details, see <a href="https://github.com/jimschubert/goreportcard/compare/v0.1.0...v0.4.0">v0.1.0..v0.4.0</a></em>

