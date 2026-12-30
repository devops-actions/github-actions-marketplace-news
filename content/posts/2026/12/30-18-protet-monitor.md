---
title: Protet Monitor
date: 2026-12-30 18:44:48 +00:00
tags:
  - protet
  - GitHub Actions
draft: false
repo: https://github.com/protet/monitor
marketplace: https://github.com/marketplace/actions/protet-monitor
version: v2.0.5
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Protet Monitor GitHub Action monitors GitHub Actions jobs to detect malware, malicious npm packages, poisoned actions, and supply chain attacks while the job runs. It provides a verdict in the job summary: **malicious**, **benign**, **unverified**, or **unsupported**, with flagged commands when a job is malicious. The Action can be added as the first step before build steps to check jobs on GitHub-hosted runners.
---


Version updated for **https://github.com/protet/monitor** to version **v2.0.5**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/protet-monitor) to find the latest changes.

## Action Summary

The Protet Monitor GitHub Action monitors GitHub Actions jobs to detect malware, malicious npm packages, poisoned actions, and supply chain attacks while the job runs. It provides a verdict in the job summary: **malicious**, **benign**, **unverified**, or **unsupported**, with flagged commands when a job is malicious. The Action can be added as the first step before build steps to check jobs on GitHub-hosted runners.

## What's Changed

- Pull request comments in a public repository now show only the verdict and a link to the run. The flagged commands stay in the job summary.
- Whether a repository is public is read from the GitHub API with the run's token. If that lookup fails, the comment is treated as public.
- Comments in private repositories are unchanged.
