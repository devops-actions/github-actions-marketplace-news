---
title: Protet Monitor
date: 2026-12-29 17:53:06 +00:00
tags:
  - protet
  - GitHub Actions
draft: false
repo: https://github.com/protet/monitor
marketplace: https://github.com/marketplace/actions/protet-monitor
version: v2.0.2
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Protet Monitor GitHub Action adds a step to automatically monitor and report on security risks in your CI/CD pipeline builds using the Protet platform, which provides malicious verdicts along with flagged commands if present. The action can be configured to fail the job when a malicious verdict is detected and post pull request comments for visibility and audit purposes.
---


Version updated for **https://github.com/protet/monitor** to version **v2.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/protet-monitor) to find the latest changes.

## Action Summary

The Protet Monitor GitHub Action adds a step to automatically monitor and report on security risks in your CI/CD pipeline builds using the Protet platform, which provides malicious verdicts along with flagged commands if present. The action can be configured to fail the job when a malicious verdict is detected and post pull request comments for visibility and audit purposes.

## What's Changed

Changes on top of v2.0.1. No new inputs, and no change to how you use the action.

- The action runs on Node 24.
- The job summary, the pull request comment (when `comment` is enabled) and the log end with a pointer to what Protet covers on GitLab runners.
- A run without a token says how to create one, with the link to sign up.
- A malicious verdict adds one line on what the full product's finding shows.
- The pull request comment marker is renamed; comments from v2.0.0 and v2.0.1 are still updated in place.

Use `protet/monitor@v2` to stay on the latest v2.

