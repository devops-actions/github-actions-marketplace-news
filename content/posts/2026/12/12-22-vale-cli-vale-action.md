---
title: Vale Linter
date: 2026-12-12 22:44:38 +00:00
tags:
  - vale-cli
  - GitHub Actions
draft: false
repo: https://github.com/vale-cli/vale-action
marketplace: https://github.com/marketplace/actions/vale-linter
version: v3.0.1
dependentsNumber: "4,390"
actionType: Docker
actionSummary: |
  The GitHub Action for Vale automates the process of running static code analysis tools like Vale on repositories. It helps in identifying and fixing errors such as typos, grammatical issues, and potential security vulnerabilities by analyzing Markdown files (and other supported formats) in pull requests or commits. The action integrates seamlessly with popular IDEs and CI/CD pipelines to ensure code quality before merging into the main branch.
---


Version updated for **https://github.com/vale-cli/vale-action** to version **v3.0.1**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **4,390** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vale-linter) to find the latest changes.

## Action Summary

The GitHub Action for Vale automates the process of running static code analysis tools like Vale on repositories. It helps in identifying and fixing errors such as typos, grammatical issues, and potential security vulnerabilities by analyzing Markdown files (and other supported formats) in pull requests or commits. The action integrates seamlessly with popular IDEs and CI/CD pipelines to ensure code quality before merging into the main branch.

## What's Changed

## Fixed

- The default `reviewdog_version` is now 0.21.3. Earlier releases intermittently failed to post results with `404 Not Found` on the check run (#160).

**Full Changelog**: https://github.com/vale-cli/vale-action/compare/v3.0.0...v3.0.1
