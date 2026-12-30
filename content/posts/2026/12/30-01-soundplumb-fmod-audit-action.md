---
title: SoundPlumb Unity & FMOD Audit
date: 2026-12-30 01:32:54 +00:00
tags:
  - soundplumb
  - GitHub Actions
draft: false
repo: https://github.com/soundplumb/fmod-audit-action
marketplace: https://github.com/marketplace/actions/soundplumb-unity-fmod-audit
version: v1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action uses SoundPlumb to audit Unity and FMOD Studio projects for broken event references and duplicate audio bloat, enhancing CI builds without opening Unity or consuming a seat. It captures these issues in pull requests, improving code quality and preventing runtime errors. The action supports both inline annotations and SARIF uploads based on repository visibility and organization settings.
---


Version updated for **https://github.com/soundplumb/fmod-audit-action** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/soundplumb-unity-fmod-audit) to find the latest changes.

## Action Summary

This GitHub Action uses SoundPlumb to audit Unity and FMOD Studio projects for broken event references and duplicate audio bloat, enhancing CI builds without opening Unity or consuming a seat. It captures these issues in pull requests, improving code quality and preventing runtime errors. The action supports both inline annotations and SARIF uploads based on repository visibility and organization settings.

## What's Changed

GitHub Action wrapper for SoundPlumb v0.1.0. Runs offline Unity + FMOD broken-reference and duplicate-bank checks in CI with SARIF and exit-code gating. Docs: https://soundplumb.mellowdata.net/docs/ci
