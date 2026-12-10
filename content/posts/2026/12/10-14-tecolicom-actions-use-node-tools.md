---
title: install-and-cache node tools
date: 2026-12-10 14:47:55 +00:00
tags:
  - tecolicom
  - GitHub Actions
draft: false
repo: https://github.com/tecolicom/actions-use-node-tools
marketplace: https://github.com/marketplace/actions/install-and-cache-node-tools
version: v1.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub action automates the installation and caching of Node.js global packages for later use in workflows. It helps streamline deployment processes by reducing repeated installation times, especially when working with a consistent set of tools across different projects. The action supports caching strategies such as per-workflow or globally, allowing users to manage their dependencies efficiently without needing to reinstall them each time.
---


Version updated for **https://github.com/tecolicom/actions-use-node-tools** to version **v1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/install-and-cache-node-tools) to find the latest changes.

## Action Summary

This GitHub action automates the installation and caching of Node.js global packages for later use in workflows. It helps streamline deployment processes by reducing repeated installation times, especially when working with a consistent set of tools across different projects. The action supports caching strategies such as per-workflow or globally, allowing users to manage their dependencies efficiently without needing to reinstall them each time.

## What's Changed

- use OS release (ID, VERSION_ID) and architecture instead of kernel
  information in the cache key hash, because hosted runners boot
  various kernels.  Existing caches are rebuilt once.
- show `uname -mrsv` output


