---
title: VeriSeal Proof-of-Kill — Catch Fake AI Tests in 6 Seconds
date: 2026-12-31 17:44:45 +00:00
tags:
  - physmat-lab
  - GitHub Actions
draft: false
repo: https://github.com/physmat-lab/veriseal-action
marketplace: https://github.com/marketplace/actions/veriseal-proof-of-kill-catch-fake-ai-tests-in-6-seconds
version: v1.1.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  VeriSeal Proof-of-Kill automates the detection of fake test cases in AI-generated code by running a dual-baseline pass, appending a comment canary to the same channel, and identifying real logic mutants within isolated sandboxes. It posts an idempotent PR comment pointing to every surviving mutant line, providing an offline-verifiable audit receipt if enabled, thereby catching potential god-tier cheats quickly and efficiently.
---


Version updated for **https://github.com/physmat-lab/veriseal-action** to version **v1.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/veriseal-proof-of-kill-catch-fake-ai-tests-in-6-seconds) to find the latest changes.

## Action Summary

VeriSeal Proof-of-Kill automates the detection of fake test cases in AI-generated code by running a dual-baseline pass, appending a comment canary to the same channel, and identifying real logic mutants within isolated sandboxes. It posts an idempotent PR comment pointing to every surviving mutant line, providing an offline-verifiable audit receipt if enabled, thereby catching potential god-tier cheats quickly and efficiently.

## What's Changed

Shortens action.yml description (<125 chars) for GitHub Marketplace indexing. Includes auto PR mutant-line comments, zero-install npx CLI, Claude Code Skill & Cursor Rule, and pallets/itsdangerous signer.py:232 witness (7.29s).
