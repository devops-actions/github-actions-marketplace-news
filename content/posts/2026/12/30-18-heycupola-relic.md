---
title: Setup Relic
date: 2026-12-30 18:51:35 +00:00
tags:
  - heycupola
  - GitHub Actions
draft: false
repo: https://github.com/heycupola/relic
marketplace: https://github.com/marketplace/actions/setup-relic
version: v0.20.3
dependentsNumber: "14"
actionType: Composite
actionSummary: |
  Relic is an open-source encrypted secret manager designed to securely manage sensitive information such as API keys, database URLs, and other credentials. It allows users to encrypt secrets on their devices and provides options to run without a plaintext `.env` file by importing from various sources like Doppler, Infisical, Vercel, and 1Password. The action facilitates end-to-end encryption, run-time decryption for agents, and built-in MCP server capabilities. Additionally, it supports platform sync with direct push to services like Vercel and Fly.io, as well as shift-left protection features such as secret scanning, validation, and CI/CD integration.
---


Version updated for **https://github.com/heycupola/relic** to version **v0.20.3**.

- This action is used across all versions by **14** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-relic) to find the latest changes.

## Action Summary

Relic is an open-source encrypted secret manager designed to securely manage sensitive information such as API keys, database URLs, and other credentials. It allows users to encrypt secrets on their devices and provides options to run without a plaintext `.env` file by importing from various sources like Doppler, Infisical, Vercel, and 1Password. The action facilitates end-to-end encryption, run-time decryption for agents, and built-in MCP server capabilities. Additionally, it supports platform sync with direct push to services like Vercel and Fly.io, as well as shift-left protection features such as secret scanning, validation, and CI/CD integration.

## What's Changed

### Patch Changes

- 75001c9: `relic agent guard` stops more ways to print a secret file: `ls -A | xargs cat`, `xargs -a .env echo`, and `git stash show -p`, `git diff` and `git show` when they would print the changes of a `.env` or key file. Plain `ls -A`, `git stash list` and `git diff --stat` go on.
