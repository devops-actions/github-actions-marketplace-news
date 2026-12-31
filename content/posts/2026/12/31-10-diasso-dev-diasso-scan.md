---
title: Diasso Scan
date: 2026-12-31 10:49:52 +00:00
tags:
  - diasso-dev
  - GitHub Actions
draft: false
repo: https://github.com/diasso-dev/diasso-scan
marketplace: https://github.com/marketplace/actions/diasso-scan
version: v0.5.43
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Diasso Scan finds AI vendors and models your code calls with file and line references. It checks if any vendor is shutting down a model and provides the date of replacement. The action automates this process by scanning GitHub repositories and generating reports detailing the AI usage in the codebase.
---


Version updated for **https://github.com/diasso-dev/diasso-scan** to version **v0.5.43**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/diasso-scan) to find the latest changes.

## Action Summary

Diasso Scan finds AI vendors and models your code calls with file and line references. It checks if any vendor is shutting down a model and provides the date of replacement. The action automates this process by scanning GitHub repositories and generating reports detailing the AI usage in the codebase.

## What's Changed


- The Action compares your pull request in a repo with submodules too now, as long as the job doesn't check them out. It used to stop at any `.gitmodules` file, even an empty one.
- A scan could get stuck for minutes on one very long file. That's fixed. One repo took 202 seconds and now takes 18.
- Speechify, LandingAI and Letta are found, in the SDKs and when you call the API directly. Thanks @jamalstingray (#171, #172, #173).



