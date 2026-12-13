---
title: Bug RCA (Evidence-Gated)
date: 2026-12-13 14:33:41 +00:00
tags:
  - yohann-li
  - GitHub Actions
draft: false
repo: https://github.com/yohann-li/bug-rca-action
marketplace: https://github.com/marketplace/actions/bug-rca-evidence-gated
version: v2.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automatically investigates a pinned commit in Docker by running an agent through acpx, verifying evidence, and posting a concise reply with source links to a GitHub Issue. It solves the problem of manually investigating docker issues by automating the process and providing clear reporting on evidence verification. The key capabilities include running agents, verifying evidence, and posting concise replies with source links.
---


Version updated for **https://github.com/yohann-li/bug-rca-action** to version **v2.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bug-rca-evidence-gated) to find the latest changes.

## Action Summary

This GitHub Action automatically investigates a pinned commit in Docker by running an agent through acpx, verifying evidence, and posting a concise reply with source links to a GitHub Issue. It solves the problem of manually investigating docker issues by automating the process and providing clear reporting on evidence verification. The key capabilities include running agents, verifying evidence, and posting concise replies with source links.

## What's Changed

## Upgrade to v2

Use the [two-job Quickstart](https://github.com/yohann-li/bug-rca-action/blob/v2.0.0/github-action/examples/quickstart.yml) on a GitHub-hosted Ubuntu runner. Keep both Action references on the same version.

- **Issue comments** — API-key investigations now run with read access. Set `comment-artifact: 'true'` and pass the redacted report to `yohann-li/bug-rca-action/github-action/publish@v2.0.0` in a separate job with `issues: write`. The `post-comment` input defaults to false and applies to managed subscription runs.
- **Docker** — Set `BUG_RCA_SANDBOX_IMAGE` to the image below. Docker remains the default backend and requires an explicit image.
- **Core** — Remove `core-package-path`. The Action builds Core with Node.js 24 from the lockfile in this revision.
- **Reproduction** — Use `github-action/reproduce` to attach project CI evidence. Trusted Linux API-key workflows can select `local-process` with bubblewrap.
- **License** — This release uses the [PolyForm Internal Use License 1.0.0](https://github.com/yohann-li/bug-rca-action/blob/v2.0.0/LICENSE). The v1 tag remains on v1.0.1.

## Sandbox image

`ghcr.io/yohann-li/bug-rca-sandbox@sha256:d5cd2440347a5148411dcb1c5c8408e47f984ab646d55249dda9f48b3dfbb9e5`

[Image build](https://github.com/yohann-li/bug-rca-action/actions/runs/49094499475) · [Setup guide](https://github.com/yohann-li/bug-rca-action/blob/v2.0.0/README.md#quickstart)

