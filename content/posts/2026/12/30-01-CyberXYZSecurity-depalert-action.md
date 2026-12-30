---
title: CyberXYZ DepAlert
date: 2026-12-30 01:43:24 +00:00
tags:
  - CyberXYZSecurity
  - GitHub Actions
draft: false
repo: https://github.com/CyberXYZSecurity/depalert-action
marketplace: https://github.com/marketplace/actions/cyberxyz-depalert
version: v1.4.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The CyberXYZ Gate GitHub Action checks dependencies in various languages and ecosystems to prevent known-malicious packages. It blocks or quarantines them by default, providing detailed information about each finding. The action also includes offline AI-agent checks to identify malicious code execution through hooks and editor tasks. Users can configure the action to run checks on specific manifests and use advanced settings to control when and how findings are reported.
---


Version updated for **https://github.com/CyberXYZSecurity/depalert-action** to version **v1.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cyberxyz-depalert) to find the latest changes.

## Action Summary

The CyberXYZ Gate GitHub Action checks dependencies in various languages and ecosystems to prevent known-malicious packages. It blocks or quarantines them by default, providing detailed information about each finding. The action also includes offline AI-agent checks to identify malicious code execution through hooks and editor tasks. Users can configure the action to run checks on specific manifests and use advanced settings to control when and how findings are reported.

## What's Changed

We recommend this version to everyone. `v1` now points to it, so `uses: CyberXYZSecurity/depalert-action@v1` gets it by itself. If you pin an exact version or a commit, please update the pin.

- **Isolated install.** `protect` installs xyz Scanner in a new folder with Python's isolated mode, so files of your repository are never imported. `api-key` goes only to the steps that call the CyberXYZ API.
- **More lockfiles.** `scan` reads npm-shrinkwrap.json, yarn.lock, pnpm-lock.yaml, bun.lock, uv.lock and every requirements*.txt.
- **A file that could not be checked fails the job.** The verdict is `error` with exit code 4, never `allow`. One case is bun's binary `bun.lockb`: run `bun install --save-text-lockfile` and commit `bun.lock`.
- **Local actions in any folder.** `code-scan` checks workflows and local actions in the whole repository, not only in `.github`.

