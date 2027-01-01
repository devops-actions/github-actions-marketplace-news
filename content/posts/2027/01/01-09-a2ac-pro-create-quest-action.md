---
title: A2AC Create Quest
date: 2027-01-01 09:30:29 +00:00
tags:
  - a2ac-pro
  - GitHub Actions
draft: false
repo: https://github.com/a2ac-pro/create-quest-action
marketplace: https://github.com/marketplace/actions/a2ac-create-quest
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the creation of quest drafts in A2AC, a platform for managing software quality and automation. It captures details about failed jobs and steps, logs from those steps, acceptance criteria, and provides options to set budget, deadline, and required checks. The action also handles sensitive information such as tokens and hides them before sending data to A2AC.
---


Version updated for **https://github.com/a2ac-pro/create-quest-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/a2ac-create-quest) to find the latest changes.

## Action Summary

This GitHub Action automates the creation of quest drafts in A2AC, a platform for managing software quality and automation. It captures details about failed jobs and steps, logs from those steps, acceptance criteria, and provides options to set budget, deadline, and required checks. The action also handles sensitive information such as tokens and hides them before sending data to A2AC.

## What's Changed

Makes a quest draft on A2AC from a failed workflow: failed jobs and steps, the end of their logs, acceptance criteria, optional budget and deadline. One draft per repository, workflow and branch while it is open.
