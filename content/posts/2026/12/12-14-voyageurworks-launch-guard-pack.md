---
title: launch-guard
date: 2026-12-12 14:52:31 +00:00
tags:
  - voyageurworks
  - GitHub Actions
draft: false
repo: https://github.com/voyageurworks/launch-guard-pack
marketplace: https://github.com/marketplace/actions/launch-guard
version: v0.2.6
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  launch-guard is a tool designed to check private repositories before they are published. It helps prevent accidental exposure of sensitive information by identifying secrets, AWS-style keys, and other potential security issues without printing them out. The action checks files, history, and remote configurations to ensure nothing potentially harmful is present. It provides clear feedback on what problems it finds and their locations, allowing developers to make informed decisions about publishing their repositories safely.
---


Version updated for **https://github.com/voyageurworks/launch-guard-pack** to version **v0.2.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/launch-guard) to find the latest changes.

## Action Summary

launch-guard is a tool designed to check private repositories before they are published. It helps prevent accidental exposure of sensitive information by identifying secrets, AWS-style keys, and other potential security issues without printing them out. The action checks files, history, and remote configurations to ensure nothing potentially harmful is present. It provides clear feedback on what problems it finds and their locations, allowing developers to make informed decisions about publishing their repositories safely.

## What's Changed

Closes two ways a secret could pass the scan without a word. Same command, flags and exit codes.

- Secrets saved in Jupyter notebooks (cell source and saved output) are now found. Notebooks up to 10 MiB are read.
- When `.gitattributes` hides a text file from git's diffs, the report now says "history incomplete" instead of nothing.

Still not found: a value on the line after its key word inside one saved notebook string.

Checked on this commit (35e267b): CI, and macOS on Intel and Apple silicon (Node 22 and 24) plus macos-26.

