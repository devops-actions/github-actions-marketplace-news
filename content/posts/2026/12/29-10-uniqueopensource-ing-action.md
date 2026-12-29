---
title: UniqueOSS ING Manifest Check
date: 2026-12-29 10:43:57 +00:00
tags:
  - uniqueopensource
  - GitHub Actions
draft: false
repo: https://github.com/uniqueopensource/ing-action
marketplace: https://github.com/marketplace/actions/uniqueoss-ing-manifest-check
version: v0.1.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the validation of an ING manifest file and optionally checks the structure and checksum of a local JSON snapshot. It ensures that the selected manifest is valid and, if specified, the JSON snapshot is both checksum-valid and structurally correct. The action requires the input paths to the manifest and optional snapshot files, and it outputs the status of these validations in the form of `manifest-status` and `snapshot-status`.
---


Version updated for **https://github.com/uniqueopensource/ing-action** to version **v0.1.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/uniqueoss-ing-manifest-check) to find the latest changes.

## Action Summary

This GitHub Action automates the validation of an ING manifest file and optionally checks the structure and checksum of a local JSON snapshot. It ensures that the selected manifest is valid and, if specified, the JSON snapshot is both checksum-valid and structurally correct. The action requires the input paths to the manifest and optional snapshot files, and it outputs the status of these validations in the form of `manifest-status` and `snapshot-status`.

## What's Changed

Validate an explicitly selected ING requirement manifest and optionally check a selected saved snapshot checksum in GitHub Actions. The action is read-only: it does not execute project tasks, scan other files or send document contents. Uses the SHA-256-pinned ING 0.1.2 package.

Qualification: [hosted Ubuntu, Windows and macOS checks](https://github.com/uniqueopensource/ing-action/actions/runs/51346222673) passed at commit `1ccf114e36b4d317d751667b920a3d5c59d18996`; Windows symlink test skipped deliberately where privilege is unavailable. This release follows the ING 0.1.2 beta scope; it is not an independent security certification.

Use the action pinned to the reviewed commit for reproducibility. See the README for usage and limitations.
