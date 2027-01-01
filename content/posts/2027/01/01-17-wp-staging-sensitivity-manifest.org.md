---
title: Validate Sensitivity Manifest
date: 2027-01-01 17:23:26 +00:00
tags:
  - wp-staging
  - GitHub Actions
draft: false
repo: https://github.com/wp-staging/sensitivity-manifest.org
marketplace: https://github.com/marketplace/actions/validate-sensitivity-manifest
version: v1.0.0
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Sensitivity Manifest action automates the validation of sensitivity policies for web applications using a JSON file that describes data storage locations and their associated security levels. It helps identify potential privacy risks in staging sites, local development environments, and AI sandboxes by ensuring compliance with best practices for handling personal data and secrets.
---


Version updated for **https://github.com/wp-staging/sensitivity-manifest.org** to version **v1.0.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/validate-sensitivity-manifest) to find the latest changes.

## Action Summary

The Sensitivity Manifest action automates the validation of sensitivity policies for web applications using a JSON file that describes data storage locations and their associated security levels. It helps identify potential privacy risks in staging sites, local development environments, and AI sandboxes by ensuring compliance with best practices for handling personal data and secrets.

## What's Changed

Validate Sensitivity Manifest v1 files in a GitHub Actions workflow, on your machine or in the [browser](https://sensitivity-manifest.org/validator/). The CLI and Action use a bundled schema and reject duplicate JSON keys. Validation checks structure. It cannot establish that every sensitive field is covered.

### GitHub Action

Save this as `.github/workflows/sensitivity-manifest.yml`. The default file is `sensitivity-manifest.json` in the workspace root. To check several files, pass one relative path per line in the `files` input.

```yaml
name: Validate Sensitivity Manifest
on: [push, pull_request]
permissions:
  contents: read
jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - uses: wp-staging/sensitivity-manifest.org@v1
```

For reproducible builds, pin the action to `99ced270f762513654dc81e76e52f1cf804f202c`.

### Offline CLI

Download `sensitivity-manifest.cjs` and check its SHA-256 against `SHA256SUMS`. Use Node.js 22 or later. No npm installation is required.

```sh
node sensitivity-manifest.cjs sensitivity-manifest.json
node sensitivity-manifest.cjs --json - < sensitivity-manifest.json
```

Exit codes are 0 for valid input, 1 for invalid manifests and 2 for usage or input errors.

[CLI and workflow guide](https://github.com/wp-staging/sensitivity-manifest.org/blob/v1.0.0/content/tools.md) · [Claude Code and Codex instructions](https://github.com/wp-staging/sensitivity-manifest.org/blob/v1.0.0/content/agents.md) · [Framework examples](https://sensitivity-manifest.org/frameworks/)

