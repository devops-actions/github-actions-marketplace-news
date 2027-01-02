---
title: "Setup Protector4J CLI"
date: 2027-01-01 23:23:43 +00:00
tags:
  - "vlinx-io"
  - GitHub Actions
draft: false
repo: "https://github.com/vlinx-io/setup-protector4j"
marketplace: "https://github.com/marketplace/actions/setup-protector4j-cli"
version: "v1.0.1"
dependentsNumber: "?"
actionType: "Node"
nodeVersion: "20"
actionSummary: "The GitHub Action `vlinx-io/setup-protector4j@v1` automates the installation and execution of Protector4J 7.0.1, a Java protection tool that provides in-memory hybrid protection with a customized HotSpot runtime. It handles security by verifying release checksums, zeroing out sensitive credentials and dependencies, and supports both GitHub-hosted and self-hosted runners for cross-platform usage. The action is particularly useful for CI/CD pipelines of Java applications to protect them from unauthorized access or tampering."
---


Version updated for **https://github.com/vlinx-io/setup-protector4j** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-protector4j-cli) to find the latest changes.

## Action Summary

The GitHub Action `vlinx-io/setup-protector4j@v1` automates the installation and execution of Protector4J 7.0.1, a Java protection tool that provides in-memory hybrid protection with a customized HotSpot runtime. It handles security by verifying release checksums, zeroing out sensitive credentials and dependencies, and supports both GitHub-hosted and self-hosted runners for cross-platform usage. The action is particularly useful for CI/CD pipelines of Java applications to protect them from unauthorized access or tampering.

## What's Changed

Protector4J 7 (7.0.1) official GitHub Action (`vlinx-io/setup-protector4j@v1`).

- Shortens `action.yml` description to meet GitHub Marketplace's 125-character requirement.
- Installs, SHA-256 verifies (fail-closed), and caches the Protector4J 7.0.1 CLI across Linux, macOS, and Windows runners.
- Supports optional credential-free `p4j --task-file` execution in CI/CD pipelines.
