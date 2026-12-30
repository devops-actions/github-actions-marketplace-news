---
title: Fix broken README images
date: 2026-12-30 09:47:52 +00:00
tags:
  - zhom
  - GitHub Actions
draft: false
repo: https://github.com/zhom/gitdebt-readme-action
marketplace: https://github.com/marketplace/actions/fix-broken-readme-images
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `fix-broken-README-images` automates the process of identifying and replacing broken images in a README file with those available from gitdebt.com. It checks for missing images, creates pull requests to update them, and ensures that only one pull request is created per set of broken images. The action outputs the number of broken images found and the address of the pull request.
---


Version updated for **https://github.com/zhom/gitdebt-readme-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fix-broken-readme-images) to find the latest changes.

## Action Summary

The GitHub Action `fix-broken-README-images` automates the process of identifying and replacing broken images in a README file with those available from gitdebt.com. It checks for missing images, creates pull requests to update them, and ensures that only one pull request is created per set of broken images. The action outputs the number of broken images found and the address of the pull request.

## What's Changed

The first version: it finds the README images that no longer load and opens a pull request that replaces them.
