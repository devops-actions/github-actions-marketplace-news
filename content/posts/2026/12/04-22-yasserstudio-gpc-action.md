---
title: GPC - Publish to Google Play
date: 2026-12-04 22:25:32 +00:00
tags:
  - yasserstudio
  - GitHub Actions
draft: false
repo: https://github.com/yasserstudio/gpc-action
marketplace: https://github.com/marketplace/actions/gpc-publish-to-google-play
version: v1.1.9
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of publishing an Android app to Google Play using the GPC CLI tool. It checks the app against Play policies before uploading, ensuring a compliant build. The action supports various options such as specifying service account credentials, package name, release files, and compliance settings like preflight gate. It also provides outputs for tracking the release status and version code.
---


Version updated for **https://github.com/yasserstudio/gpc-action** to version **v1.1.9**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gpc-publish-to-google-play) to find the latest changes.

## Action Summary

This GitHub Action automates the process of publishing an Android app to Google Play using the GPC CLI tool. It checks the app against Play policies before uploading, ensuring a compliant build. The action supports various options such as specifying service account credentials, package name, release files, and compliance settings like preflight gate. It also provides outputs for tracking the release status and version code.

## What's Changed

## What's Changed

- feat: the action now installs GPC 1.2.1 by default, verified against SHA-256 checksums pinned in this repository. See the [GPC v1.2.1 release](https://github.com/yasserstudio/gpc/releases/tag/v1.2.1).
- fix: `rollout: 100`, or `user-fraction: 1.0`, now releases to all users. With GPC 1.2.0 and earlier, Google rejected it.

A `status` that conflicts with the rollout (`completed` or `draft` with a partial rollout, or `inProgress` at 100%) now fails before the upload starts, with `RELEASE_STATUS_CONFLICT`. Google rejected these combinations before, so a workflow that worked keeps working.

To stay on an earlier version, set `gpc-version`.

**Full Changelog**: https://github.com/yasserstudio/gpc-action/compare/v1.1.8...v1.1.9
