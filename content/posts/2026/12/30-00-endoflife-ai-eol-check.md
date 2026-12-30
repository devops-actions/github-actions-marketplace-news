---
title: EOL Check — end-of-life software gate
date: 2026-12-30 00:45:06 +00:00
tags:
  - endoflife-ai
  - GitHub Actions
draft: false
repo: https://github.com/endoflife-ai/eol-check
marketplace: https://github.com/marketplace/actions/eol-check-end-of-life-software-gate
version: v1.4.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The eol-check GitHub Action automatically scans your repository for runtime versions and checks them against end-of-life software data from endoflife.ai. It supports various languages and platforms including Node.js, Python, Ruby, Go, Docker images, and more. The action can also process Software Bill of Materials (SBOM) files to check the lifecycle of components. If a version is past end-of-life, it fails the build; if close, it provides a warning with an expiration date.
---


Version updated for **https://github.com/endoflife-ai/eol-check** to version **v1.4.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eol-check-end-of-life-software-gate) to find the latest changes.

## Action Summary

The eol-check GitHub Action automatically scans your repository for runtime versions and checks them against end-of-life software data from endoflife.ai. It supports various languages and platforms including Node.js, Python, Ruby, Go, Docker images, and more. The action can also process Software Bill of Materials (SBOM) files to check the lifecycle of components. If a version is past end-of-life, it fails the build; if close, it provides a warning with an expiration date.

## What's Changed

The job summary now ends with one line on the endoflife.ai API and a free key, shown only when no api-key input is set. The report output is unchanged. No change to checks, inputs or outputs.
