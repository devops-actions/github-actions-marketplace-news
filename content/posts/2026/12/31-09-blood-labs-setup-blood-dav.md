---
title: Setup blood-dav
date: 2026-12-31 09:16:30 +00:00
tags:
  - blood-labs
  - GitHub Actions
draft: false
repo: https://github.com/blood-labs/setup-blood-dav
marketplace: https://github.com/marketplace/actions/setup-blood-dav
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action runs the blood-dav WebDAV server within a job's isolated environment, providing a temporary URL accessible to subsequent steps. It supports basic authentication via HTTPS and offers features like serving files, testing authenticated requests, and managing lifecycle processes on Linux and macOS runners. The action uses an ephemeral server that starts with anonymous HTTP by default but can be configured for Basic or Digest authentication using disposable credentials.
---


Version updated for **https://github.com/blood-labs/setup-blood-dav** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-blood-dav) to find the latest changes.

## Action Summary

This GitHub Action runs the blood-dav WebDAV server within a job's isolated environment, providing a temporary URL accessible to subsequent steps. It supports basic authentication via HTTPS and offers features like serving files, testing authenticated requests, and managing lifecycle processes on Linux and macOS runners. The action uses an ephemeral server that starts with anonymous HTTP by default but can be configured for Basic or Digest authentication using disposable credentials.

## What's Changed

Start an empty WebDAV server for a GitHub Actions job on Linux x86-64, Linux Arm64 or macOS Apple Silicon.

```yaml
- uses: blood-labs/setup-blood-dav@v1.0.0
  id: dav
- name: Check the root folder
  env:
    DAV_URL: ${{ steps.dav.outputs.url }}
  run: |
    curl -fsS -X PROPFIND -H 'Depth: 0' "$DAV_URL"
```

Each invocation verifies the pinned download, starts an in-memory server on a separate loopback port and waits for a WebDAV response. The step returns `url` and `version`. The post-job hook stops the server and removes its temporary files.

**Use an isolated runner and disposable test data.** The action runs the [blood-dav v0.7.0 developer preview](https://github.com/blood-labs/blood-dav/releases/tag/v0.7.0). Other local processes can read and write the same files.

[Full workflow example](https://github.com/blood-labs/setup-blood-dav/blob/v1.0.0/README.md#try-it) · [Test run](https://github.com/blood-labs/setup-blood-dav/actions/runs/52812232283)
