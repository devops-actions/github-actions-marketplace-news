---
title: Answerable AI Review
date: 2026-12-18 07:06:04 +00:00
tags:
  - thomas-sodon
  - GitHub Actions
draft: false
repo: https://github.com/thomas-sodon/answerable-ai-review
marketplace: https://github.com/marketplace/actions/answerable-ai-review
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates AI-based code reviews on pull requests by integrating with Claude, a language model. It reads the changes in a PR, sends them to Claude for structured feedback, and posts this feedback as inline comments. The action ensures that a pull request cannot be merged until all findings are resolved or answered.
---


Version updated for **https://github.com/thomas-sodon/answerable-ai-review** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/answerable-ai-review) to find the latest changes.

## Action Summary

This GitHub Action automates AI-based code reviews on pull requests by integrating with Claude, a language model. It reads the changes in a PR, sends them to Claude for structured feedback, and posts this feedback as inline comments. The action ensures that a pull request cannot be merged until all findings are resolved or answered.

## What's Changed

## [0.3.0](https://github.com/thomas-sodon/answerable-ai-review/compare/v0.2.1...v0.3.0) (2026-12-17)


### ⚠ BREAKING CHANGES

* count only stated answers from people with write access ([#29](https://github.com/thomas-sodon/answerable-ai-review/issues/29))

### Features

* check disputed findings against the code ([#33](https://github.com/thomas-sodon/answerable-ai-review/issues/33)) ([58e9f78](https://github.com/thomas-sodon/answerable-ai-review/commit/58e9f78b7c61a1235cbc4eb3110dcd401e0d3f80))
* count only stated answers from people with write access ([#29](https://github.com/thomas-sodon/answerable-ai-review/issues/29)) ([e7c76ff](https://github.com/thomas-sodon/answerable-ai-review/commit/e7c76ff02fd630419beecfd8a4a2afc159792128))


### Bug Fixes

* don't fail a review because the model tried StructuredOutput ([#34](https://github.com/thomas-sodon/answerable-ai-review/issues/34)) ([836d6d5](https://github.com/thomas-sodon/answerable-ai-review/commit/836d6d52f472283aa8461732aeeec25894e164d7))
* resolve fixed threads that only mention an issue ([#31](https://github.com/thomas-sodon/answerable-ai-review/issues/31)) ([8311728](https://github.com/thomas-sodon/answerable-ai-review/commit/8311728ef0108dade193554d9ddbb864e131c720))
