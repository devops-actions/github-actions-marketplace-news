---
title: Vajra Community
date: 2026-12-31 02:02:01 +00:00
tags:
  - prateek121
  - GitHub Actions
draft: false
repo: https://github.com/prateek121/vajra-community
marketplace: https://github.com/marketplace/actions/vajra-community
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  VAJRA Community Edition is a GitHub Action that automates the vulnerability analysis and management process. It reviews local repository configurations and existing SARIF reports, assigns stable identifiers to findings, tracks ownership and deadlines, and blocks expired exceptions to prevent stale work from affecting the review process. The action helps in maintaining a clear and organized vulnerability management workflow.
---


Version updated for **https://github.com/prateek121/vajra-community** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vajra-community) to find the latest changes.

## Action Summary

VAJRA Community Edition is a GitHub Action that automates the vulnerability analysis and management process. It reviews local repository configurations and existing SARIF reports, assigns stable identifiers to findings, tracks ownership and deadlines, and blocks expired exceptions to prevent stale work from affecting the review process. The action helps in maintaining a clear and organized vulnerability management workflow.

## What's Changed

## First stable release

**VAJRA** stands for **Vulnerability Analysis, Judgment, Research & Automation**.

Review up to 250 checkouts, import local SARIF or existing Repo Guardrail Scan reports, and assign owners or expiring exceptions. Missing evidence makes the review incomplete. Open the dashboard offline and verify the five-file evidence bundle against its manifest.

### Try it locally

Download `vajra-community.pyz` and compare its digest with the [published checksum](https://github.com/prateek121/vajra-community/blob/v1.0.0/README.md#try-the-demo). Run with Python 3.11 or later on Linux or macOS.

```sh
python3 -IS vajra-community.pyz --demo --out demo
python3 -IS vajra-community.pyz --verify demo
```

The demo exits 1 intentionally. Open `demo/index.html` to inspect seven current findings and one item to recheck. You can also download the synthetic `demo.html` directly. The wheel needs PyYAML. The standalone application includes its parser.

[Operator guide](https://github.com/prateek121/vajra-community/blob/v1.0.0/docs/operations.md) · [Test matrix](https://github.com/prateek121/vajra-community/actions/runs/52725397040) · [Share a workflow](https://github.com/prateek121/vajra-community/issues/new?template=workflow.yml)

Pin the GitHub Action to `prateek121/vajra-community@0db9b420fa6a972c2db25804aac44aa791a6cf09`. The default setup downloads a digest-checked parser source. A pre-staged archive works offline.

These are configuration and evidence checks. A passing result does not establish application security or compliance.

