---
title: TREK Plugin
date: 2026-12-30 09:40:52 +00:00
tags:
  - simps
  - GitHub Actions
draft: false
repo: https://github.com/simps/trek-plugin-action
marketplace: https://github.com/marketplace/actions/trek-plugin
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The TREK Plugin Action automates the validation, packaging, signing, and publishing of TREK plugins using GitHub Actions. It checks each plugin in a pull request, creates a ZIP file containing the plugin, and publishes it to the TREK registry once merged into `main`. The action uses the official TREK SDK for validation and packing.
---


Version updated for **https://github.com/simps/trek-plugin-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/trek-plugin) to find the latest changes.

## Action Summary

The TREK Plugin Action automates the validation, packaging, signing, and publishing of TREK plugins using GitHub Actions. It checks each plugin in a pull request, creates a ZIP file containing the plugin, and publishes it to the TREK registry once merged into `main`. The action uses the official TREK SDK for validation and packing.

## What's Changed

Validate, package, sign and publish TREK plugins from GitHub Actions with the official `trek-plugin` CLI.

- Run `setup`, `validate`, `pack`, `sign`, `preflight`, `submit` or `publish`.
- Publish a signed plugin release and open a pull request in the TREK registry. Retries verify the uploaded ZIP and reuse the existing pull request.
- Pass checksums, signatures and release URLs to later workflow steps.

### Validate a plugin after checkout

```yaml
- uses: simps/trek-plugin-action@v1
  with:
    command: validate
```

[Documentation](https://github.com/simps/trek-plugin-action/blob/v1.0.0/README.md) · [简体中文](https://github.com/simps/trek-plugin-action/blob/v1.0.0/README.zh-CN.md)
