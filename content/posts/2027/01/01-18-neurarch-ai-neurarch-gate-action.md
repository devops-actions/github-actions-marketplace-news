---
title: neurarch gate
date: 2027-01-01 18:26:05 +00:00
tags:
  - neurarch-ai
  - GitHub Actions
draft: false
repo: https://github.com/neurarch-ai/neurarch-gate-action
marketplace: https://github.com/marketplace/actions/neurarch-gate
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, neurarch gate, automates the release gate by performing various checks on open-weight models and their configurations. It ensures that the model code and manifests are up-to-date, that the launch scripts and configurations are compatible with the GPU used, and that the prompts render correctly. The action returns a verdict (admit, review, or refuse) based on these checks and outputs detailed reports for further analysis.
---


Version updated for **https://github.com/neurarch-ai/neurarch-gate-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/neurarch-gate) to find the latest changes.

## Action Summary

This GitHub Action, neurarch gate, automates the release gate by performing various checks on open-weight models and their configurations. It ensures that the model code and manifests are up-to-date, that the launch scripts and configurations are compatible with the GPU used, and that the prompts render correctly. The action returns a verdict (admit, review, or refuse) based on these checks and outputs detailed reports for further analysis.

## What's Changed

- A pre-commit hook, `neurarch-pin-check`: fails a commit that adds a Hugging Face download not pinned to a commit. Offline. See the README.
- The Action's default CLI is `neurarch@0.5.9` (Apache-2.0).
