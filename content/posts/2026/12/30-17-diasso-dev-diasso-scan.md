---
title: Diasso Scan
date: 2026-12-30 17:24:21 +00:00
tags:
  - diasso-dev
  - GitHub Actions
draft: false
repo: https://github.com/diasso-dev/diasso-scan
marketplace: https://github.com/marketplace/actions/diasso-scan
version: v0.5.39
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Diasso Scan identifies AI vendors and models used in a codebase, along with the files and lines where they are called. It provides reports on which vendors shut down models and offers a subprocessor list for review by security teams. The tool only reads files and doesn't run or call any vendor's services.
---


Version updated for **https://github.com/diasso-dev/diasso-scan** to version **v0.5.39**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/diasso-scan) to find the latest changes.

## Action Summary

Diasso Scan identifies AI vendors and models used in a codebase, along with the files and lines where they are called. It provides reports on which vendors shut down models and offers a subprocessor list for review by security teams. The tool only reads files and doesn't run or call any vendor's services.

## What's Changed


- New vendor: Azure AI Speech, for the Python and Node SDKs (@maxlongartist, #150).
- The last line of a scan is plain now, like "Your code calls 2 AI vendors". Lines we don't need stay out of it. If a script of yours reads that line, read `ai-subprocessors.json` instead.
- The Action's job summary lists models with an end date. Before, that was only in the log.
- The README has the whole workflow file for the Action, and the command that starts a baseline works in a repo without a `.github` folder.



