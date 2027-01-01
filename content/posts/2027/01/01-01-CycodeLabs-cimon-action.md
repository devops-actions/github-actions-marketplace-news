---
title: Cimon by Cycode
date: 2027-01-01 01:52:26 +00:00
tags:
  - CycodeLabs
  - GitHub Actions
draft: false
repo: https://github.com/CycodeLabs/cimon-action
marketplace: https://github.com/marketplace/actions/cimon-by-cycode
version: v1.0.10
dependentsNumber: "61"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `cycodelabs/cimon-action` deploys the Cimon agent into any desired GitHub Actions build. It supports Linux, Windows, and macOS runners. The action is based on NodeJS and includes pre- and post-scripts to deploy and shut down the agent. The main purpose of this action is to provide runtime security for CI/CD pipelines by detecting and stopping software supply-chain attacks.
---


Version updated for **https://github.com/CycodeLabs/cimon-action** to version **v1.0.10**.

- This action is used across all versions by **61** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cimon-by-cycode) to find the latest changes.

## Action Summary

The GitHub Action `cycodelabs/cimon-action` deploys the Cimon agent into any desired GitHub Actions build. It supports Linux, Windows, and macOS runners. The action is based on NodeJS and includes pre- and post-scripts to deploy and shut down the agent. The main purpose of this action is to provide runtime security for CI/CD pipelines by detecting and stopping software supply-chain attacks.

## What's Changed

- **Updated GitHub Actions toolkit packages.** Both actions use the current major versions of `@actions/artifact`, `@actions/core`, `@actions/exec` and `@actions/http-client`, and the attest action of `@actions/tool-cache`. The bundles carry newer versions of the libraries these bring in, such as undici, the Octokit packages and fast-xml-parser. Inputs and outputs are unchanged.
- **The attest action runs on Node.js 24.** It declared `node20` before; the agent action already ran on `node24`. A self-hosted runner needs GitHub Actions runner v2.327.1 or later, the first version that can run `node24` actions.
- **A failed artifact upload no longer fails the attest step.** When a provenance or SBOM report can't be uploaded as a workflow artifact, the attest action logs a warning and continues. Before, the step ended with an error, even with `fail-on-error: false`. On GitHub Enterprise Server the action can't upload workflow artifacts at all: set `report-artifact: false` there to skip the uploads. The attestation files are written to the workspace either way.
- **`cycodelabs/cimon-action@v1` stays on v1.0.9 for now.** Use `cycodelabs/cimon-action@v1.0.10` to run this release.

