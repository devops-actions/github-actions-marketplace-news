---
title: Runseal Verify
date: 2026-12-12 14:42:27 +00:00
tags:
  - zambodotdev
  - GitHub Actions
draft: false
repo: https://github.com/zambodotdev/runseal-action
marketplace: https://github.com/marketplace/actions/runseal-verify
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Runseal Verify GitHub Action automates the verification of Runseal evaluation receipts in CI pipelines to prevent tampered or incomplete runs from being shipped silently. It checks each receipt against a run manifest or evidence pack, ensuring that all required runs are present and no extras are included, providing comprehensive verdicts for downstream steps.
---


Version updated for **https://github.com/zambodotdev/runseal-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/runseal-verify) to find the latest changes.

## Action Summary

The Runseal Verify GitHub Action automates the verification of Runseal evaluation receipts in CI pipelines to prevent tampered or incomplete runs from being shipped silently. It checks each receipt against a run manifest or evidence pack, ensuring that all required runs are present and no extras are included, providing comprehensive verdicts for downstream steps.

## What's Changed

First release of the Runseal Verify action.

Verify Runseal AER-1 receipts in CI: fail the build on a tampered, incomplete or unverifiable eval run.

What is in this release:
- Composite action (action.yml) that sets up Python 3.12, installs runsealtech==0.5.0 and verifies receipts, evidence packs and manifest bound packs.
- Inputs: receipt (file or directory), pack, manifest, fail-on (default any).
- Every verdict lands in the job summary with the receipt id and the verdict; the overall verdict is also a step output.
- Live tested in this repo: a sealed run verifies green, and the same receipt with one byte changed fails the job. See the two test workflows under Actions.

Usage:
    - uses: zambodotdev/runseal-action@v1
      with:
        receipt: receipts

Built by Brennan Zambo. Runseal: https://runseal.tech
