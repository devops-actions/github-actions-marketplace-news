---
title: Protet Monitor
date: 2026-12-30 02:03:10 +00:00
tags:
  - protet
  - GitHub Actions
draft: false
repo: https://github.com/protet/monitor
marketplace: https://github.com/marketplace/actions/protet-monitor
version: v2.0.3
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Protet Monitor GitHub Action automates CI/CD pipeline security by monitoring one specific job on a GitHub-hosted runner. It reports whether the build is malicious, benign, unverified, or unsupported through job summaries and pull request comments, helping teams identify and address suspicious activities in their builds. This action provides a simple way to enhance pipeline security without requiring any changes to `.gitlab-ci.yml` files.
---


Version updated for **https://github.com/protet/monitor** to version **v2.0.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/protet-monitor) to find the latest changes.

## Action Summary

The Protet Monitor GitHub Action automates CI/CD pipeline security by monitoring one specific job on a GitHub-hosted runner. It reports whether the build is malicious, benign, unverified, or unsupported through job summaries and pull request comments, helping teams identify and address suspicious activities in their builds. This action provides a simple way to enhance pipeline security without requiring any changes to `.gitlab-ci.yml` files.

## What's Changed

Reconnects the verdict feed after a dropped connection and resumes where it stopped, so verdicts sent during a short network interruption are no longer missed.
