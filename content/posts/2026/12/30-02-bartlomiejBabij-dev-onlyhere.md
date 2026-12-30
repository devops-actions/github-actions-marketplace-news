---
title: OnlyHere — Works on My Machine
date: 2026-12-30 02:00:42 +00:00
tags:
  - bartlomiejBabij-dev
  - GitHub Actions
draft: false
repo: https://github.com/bartlomiejBabij-dev/onlyhere
marketplace: https://github.com/marketplace/actions/onlyhere-works-on-my-machine
version: v0.1.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `onlyhere` automates the process of finding the source of configuration differences between local and remote environments. It compares a command's output in the current directory and a fresh clone to identify the smallest set of changes that result in success. This helps developers quickly locate why their project works only on their machine, such as ignored files or missing environment variables.
---


Version updated for **https://github.com/bartlomiejBabij-dev/onlyhere** to version **v0.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/onlyhere-works-on-my-machine) to find the latest changes.

## Action Summary

`onlyhere` automates the process of finding the source of configuration differences between local and remote environments. It compares a command's output in the current directory and a fresh clone to identify the smallest set of changes that result in success. This helps developers quickly locate why their project works only on their machine, such as ignored files or missing environment variables.

## What's Changed

## What's Changed
* Published **OnlyHere** to the GitHub Marketplace!
* Updated action metadata in `action.yml` for Marketplace compatibility.

### Quick Usage in GitHub Actions
```yaml
- name: Run OnlyHere
  uses: bartlomiejBabij-dev/onlyhere@v0.1.1
```
