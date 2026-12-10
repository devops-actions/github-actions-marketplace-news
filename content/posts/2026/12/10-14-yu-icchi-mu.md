---
title: mu action
date: 2026-12-10 14:39:18 +00:00
tags:
  - yu-icchi
  - GitHub Actions
draft: false
repo: https://github.com/yu-icchi/mu
marketplace: https://github.com/marketplace/actions/mu-action
version: mu/v0.0.11
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  mu is a GitHub Action that automates Terraform plan and apply operations for projects in pull requests. It automatically plans and applies changes to specified directories when pull requests are opened or updated, saving the plan as an Actions artifact and locking it to the pull request. This eliminates the need for server-side state management, keeping all state within GitHub actions artifacts, labels, comments, and commit statuses.
---


Version updated for **https://github.com/yu-icchi/mu** to version **mu/v0.0.11**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mu-action) to find the latest changes.

## Action Summary

mu is a GitHub Action that automates Terraform plan and apply operations for projects in pull requests. It automatically plans and applies changes to specified directories when pull requests are opened or updated, saving the plan as an Actions artifact and locking it to the pull request. This eliminates the need for server-side state management, keeping all state within GitHub actions artifacts, labels, comments, and commit statuses.

## What's Changed

- feat: Encrypt plan files with a shared key (#35) (6bf9274)
- fix: Release every lock a pull request holds (#34) (ccad40a)
- fix: Apply projects changed outside their dir, and support -w (#33) (329b571)
- fix: Count approvals correctly and escape project names in artifact names (#32) (b8998d3)
- docs: Document setup, configuration and commands in the README (#31) (316a4d7)
- chore: Make the action.yaml bump PR step safe to re-run (#30) (f3fdcdc)
- chore: Update mu version to v0.0.10 (#29) (54813d6)
- chore: Open the action.yaml version bump PR after releasing mu (#28) (d394c78)
- chore: Allow releasing mu manually from the Actions tab (#27) (5209f32)
- fix: Fix terraform installation and update Go and all dependencies to latest (#26) (56273d4)
