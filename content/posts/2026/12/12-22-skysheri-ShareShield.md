---
title: ShareShield
date: 2026-12-12 22:50:47 +00:00
tags:
  - skysheri
  - GitHub Actions
draft: false
repo: https://github.com/skysheri/ShareShield
marketplace: https://github.com/marketplace/actions/shareshield
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  ShareShield is a local application that inspects files for sensitive information such as email addresses, credentials, private keys, and user paths before sharing them. It provides features to review, search, and export potentially sensitive content while keeping the original files unchanged. The action helps ensure security by identifying and redacting sensitive data before distribution.
---


Version updated for **https://github.com/skysheri/ShareShield** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shareshield) to find the latest changes.

## Action Summary

ShareShield is a local application that inspects files for sensitive information such as email addresses, credentials, private keys, and user paths before sharing them. It provides features to review, search, and export potentially sensitive content while keeping the original files unchanged. The action helps ensure security by identifying and redacting sensitive data before distribution.

## What's Changed

**Download ShareShield.exe in Assets.** Windows x64, portable, no Python installation or administrator privileges required.

Open the file, select a document or folder and review the results. Export a separate copy to a different folder and check it before sharing. All inspection happens locally. Files that pass a scan can still contain identifying details.

**Integrity** · The executable is unsigned. Windows may show an unknown publisher warning. Download from this repository only. Compare the output of `Get-FileHash .\ShareShield.exe -Algorithm SHA256` with the included checksum. Do not disable your security software.

The packaged app was tested on a Windows runner with Python off PATH. The test opens the dashboard, scans a synthetic contact file, filters findings and exports a redacted copy while preserving the original.

[Usage and format limits](https://github.com/skysheri/ShareShield#desktop-workflow)

