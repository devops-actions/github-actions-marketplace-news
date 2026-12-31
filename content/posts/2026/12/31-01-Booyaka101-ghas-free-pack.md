---
title: ghas-free-pack
date: 2026-12-31 01:47:13 +00:00
tags:
  - Booyaka101
  - GitHub Actions
draft: false
repo: https://github.com/Booyaka101/ghas-free-pack
marketplace: https://github.com/marketplace/actions/ghas-free-pack
version: v1.4.2
dependentsNumber: "7"
actionType: Docker
actionSummary: |
  `ghas-free-pack` is a GitHub Action that automates the security scanning of Shell, Dockerfiles, Terraform configurations (HCL), and PHP files. It provides a unified SARIF output format without requiring users to sign up or manage accounts, making it accessible to all repositories and projects. The action uses established open-source scanners, such as Trivy for Terraform HCL files, and supports multiple ecosystems, including Shell/Bash, Dockerfiles, and PHP, which is not covered by GitHub's AI security detections.
---


Version updated for **https://github.com/Booyaka101/ghas-free-pack** to version **v1.4.2**.

- This action is used across all versions by **7** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ghas-free-pack) to find the latest changes.

## Action Summary

`ghas-free-pack` is a GitHub Action that automates the security scanning of Shell, Dockerfiles, Terraform configurations (HCL), and PHP files. It provides a unified SARIF output format without requiring users to sign up or manage accounts, making it accessible to all repositories and projects. The action uses established open-source scanners, such as Trivy for Terraform HCL files, and supports multiple ecosystems, including Shell/Bash, Dockerfiles, and PHP, which is not covered by GitHub's AI security detections.

## What's Changed

Fixes CodeQL alert #1 in `src/comment.js` and ships the latest verified scanner pins.

- Escaped backslashes before pipes in `mdEscape`, normalized lone carriage returns, and truncated before escaping so long findings cannot end in a dangling backslash before a Markdown table delimiter.
- Includes the verified Hadolint and PHPStan pin refresh from #28.

Merged via #29.
