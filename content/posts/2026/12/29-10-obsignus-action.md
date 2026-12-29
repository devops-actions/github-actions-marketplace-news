---
title: Obsignus
date: 2026-12-29 10:34:27 +00:00
tags:
  - obsignus
  - GitHub Actions
draft: false
repo: https://github.com/obsignus/action
marketplace: https://github.com/marketplace/actions/obsignus
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Obsignus GitHub Action automates the process of giving files a qualified electronic time stamp from an EU eIDAS-regulated trust service provider using the Obsignus API. It supports verifying these time stamps and can be used to prove the existence and integrity of files, such as those in release artifacts or reports. The action is designed to streamline workflows by handling the complex process of sending files to Obsignus, receiving their time-stamps, and potentially unzipping and verifying them back on the runner.
---


Version updated for **https://github.com/obsignus/action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/obsignus) to find the latest changes.

## Action Summary

The Obsignus GitHub Action automates the process of giving files a qualified electronic time stamp from an EU eIDAS-regulated trust service provider using the Obsignus API. It supports verifying these time stamps and can be used to prove the existence and integrity of files, such as those in release artifacts or reports. The action is designed to streamline workflows by handling the complex process of sending files to Obsignus, receiving their time-stamps, and potentially unzipping and verifying them back on the runner.

## What's Changed

- The `verify` operation checks a proof bundle that also holds the file it time-stamps, next to its proof (`devis.pdf` and `devis.pdf.tsr`), such as the examples of the Obsignus website or a folder zipped again with the file. It said that such an archive was not a proof bundle. The hash of the file is computed on the runner, and the file is not sent; `checked.document` says that the file is the one in the bundle. The file of the same name next to the bundle, or in `documents-dir`, goes first.
- An archive too large to be a proof bundle gets a message that says how to check a bundle kept with a large file.
- File names with accents are read correctly in an archive that does not declare them as UTF-8, such as one made by the Finder of macOS.

