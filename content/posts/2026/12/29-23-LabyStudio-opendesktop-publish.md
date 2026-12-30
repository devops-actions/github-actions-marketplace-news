---
title: Publish to KDE Store, Pling and AppImageHub
date: 2026-12-29 23:32:53 +00:00
tags:
  - LabyStudio
  - GitHub Actions
draft: false
repo: https://github.com/LabyStudio/opendesktop-publish
marketplace: https://github.com/marketplace/actions/publish-to-kde-store-pling-and-appimagehub
version: v1.1.2
dependentsNumber: "3"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of publishing releases to various KDE and open-source software stores like the KDE Store, Pling, and AppImageHub. It uploads Linux files with appropriate package types and architectures, sets the product version based on the latest release, adds release notes as a changelog entry, and archives any previously uploaded files that are no longer needed. The action supports multiple configurations such as selecting specific assets, describing them, or specifying download links instead of uploading files.
---


Version updated for **https://github.com/LabyStudio/opendesktop-publish** to version **v1.1.2**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/publish-to-kde-store-pling-and-appimagehub) to find the latest changes.

## Action Summary

This GitHub Action automates the process of publishing releases to various KDE and open-source software stores like the KDE Store, Pling, and AppImageHub. It uploads Linux files with appropriate package types and architectures, sets the product version based on the latest release, adds release notes as a changelog entry, and archives any previously uploaded files that are no longer needed. The action supports multiple configurations such as selecting specific assets, describing them, or specifying download links instead of uploading files.

## What's Changed

Fixes uploads failing with "the edit page has no fileServerUri, clientId, ownerId": opendesktop.org now issues a short-lived upload ticket for each file, and the action uses it. No change to the inputs.
