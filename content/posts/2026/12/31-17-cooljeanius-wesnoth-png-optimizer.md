---
title: PNG Optimizer
date: 2026-12-31 17:41:45 +00:00
tags:
  - cooljeanius
  - GitHub Actions
draft: false
repo: https://github.com/cooljeanius/wesnoth-png-optimizer
marketplace: https://github.com/marketplace/actions/png-optimizer
version: v1.2.4
dependentsNumber: "?"
actionType: Docker
actionSummary: |
  The Wesnoth Image Optimizer is a GitHub Action that verifies PNG images in a Wesnoth add-on repository. It uses the `woptipng` tool to optimize images and checks their size against a specified threshold compared to compressed versions from a partially cloned Wesnoth repository. The action can also specify a specific Wesnoth version for validation and validate files or folders within the project. It supports both verification and optimization workflows, with options to continue running even if some optimizations fail, and commit changes directly to the repository or create a pull request.
---


Version updated for **https://github.com/cooljeanius/wesnoth-png-optimizer** to version **v1.2.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/png-optimizer) to find the latest changes.

## Action Summary

The Wesnoth Image Optimizer is a GitHub Action that verifies PNG images in a Wesnoth add-on repository. It uses the `woptipng` tool to optimize images and checks their size against a specified threshold compared to compressed versions from a partially cloned Wesnoth repository. The action can also specify a specific Wesnoth version for validation and validate files or folders within the project. It supports both verification and optimization workflows, with options to continue running even if some optimizations fail, and commit changes directly to the repository or create a pull request.

## What's Changed

## What's Changed
* Fix false failures from interleaved optimizer output by @cooljeanius in https://github.com/cooljeanius/wesnoth-png-optimizer/pull/8
* Fix Bandit workflow lint findings by @cooljeanius in https://github.com/cooljeanius/wesnoth-png-optimizer/pull/9
* Fix actionable hadolint findings by @cooljeanius in https://github.com/cooljeanius/wesnoth-png-optimizer/pull/10
* Add ShellCheck to CI lint job by @cooljeanius in https://github.com/cooljeanius/wesnoth-png-optimizer/pull/11


**Full Changelog**: https://github.com/cooljeanius/wesnoth-png-optimizer/compare/v1.2.3...v1.2.4
