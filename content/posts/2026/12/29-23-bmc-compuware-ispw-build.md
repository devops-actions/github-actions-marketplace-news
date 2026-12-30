---
title: Code Pipeline Build
date: 2026-12-29 23:30:30 +00:00
tags:
  - bmc-compuware
  - GitHub Actions
draft: false
repo: https://github.com/bmc-compuware/ispw-build
marketplace: https://github.com/marketplace/actions/code-pipeline-build
version: v1.7
dependentsNumber: "13"
actionType: Node
nodeVersion: 12
actionSummary: |
  This GitHub Action automates the process of building code in a BMC AMI DevX Workbench Code Pipeline on a mainframe. It allows users to trigger builds from their GitHub Actions workflows, either by syncing source from a git repository or using existing source already in Code Pipeline. The action supports multiple authentication methods, including CES token and certificate, and can build specific tasks based on task IDs or assignment containers.
---


Version updated for **https://github.com/bmc-compuware/ispw-build** to version **v1.7**.

- This action is used across all versions by **13** repositories.

## Action Type
This is a **Node** action using Node version **12**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/code-pipeline-build) to find the latest changes.

## Action Summary

This GitHub Action automates the process of building code in a BMC AMI DevX Workbench Code Pipeline on a mainframe. It allows users to trigger builds from their GitHub Actions workflows, either by syncing source from a git repository or using existing source already in Code Pipeline. The action supports multiple authentication methods, including CES token and certificate, and can build specific tasks based on task IDs or assignment containers.

## What's Changed

- Upgraded undici from 5.29.0 to 6.29.1.
- Upgraded Axios to address security vulnerabilities.
