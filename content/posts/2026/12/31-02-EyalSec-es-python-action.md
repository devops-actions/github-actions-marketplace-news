---
title: EyalSec es-python
date: 2026-12-31 02:07:13 +00:00
tags:
  - EyalSec
  - GitHub Actions
draft: false
repo: https://github.com/EyalSec/es-python-action
marketplace: https://github.com/marketplace/actions/eyalsec-es-python
version: v1.1.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates runtime security testing (RASP) by identifying potential vulnerabilities in Python applications that involve external data inputs such as requests, sockets, files, or dynamic imports. It uses the `es-python` tool to monitor and report on suspicious operations, providing a detailed flow log of where the data came from and how it was used. This helps developers identify security issues early in the development process before they can cause harm. The action is designed for Python 3.9 to 3.14 and runs on Linux runners.
---


Version updated for **https://github.com/EyalSec/es-python-action** to version **v1.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eyalsec-es-python) to find the latest changes.

## Action Summary

This GitHub Action automates runtime security testing (RASP) by identifying potential vulnerabilities in Python applications that involve external data inputs such as requests, sockets, files, or dynamic imports. It uses the `es-python` tool to monitor and report on suspicious operations, providing a detailed flow log of where the data came from and how it was used. This helps developers identify security issues early in the development process before they can cause harm. The action is designed for Python 3.9 to 3.14 and runs on Linux runners.

## What's Changed

Fail the check when a test drives outside input into a SQL query or a shell command.

- README: the copy-paste workflow comes first, followed by the three steps that give it a key.
- The sample summary is from a run of the bundled example against eyalsec.com.

Use it as `EyalSec/es-python-action@v1`. Guide: https://eyalsec.com/docs/ci
