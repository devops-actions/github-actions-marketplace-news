---
title: Weirkey gate
date: 2026-12-29 00:36:02 +00:00
tags:
  - Worked-Fine-In-Dev
  - GitHub Actions
draft: false
repo: https://github.com/Worked-Fine-In-Dev/weirkey-gate
marketplace: https://github.com/marketplace/actions/weirkey-gate
version: v2.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `Worked-Fine-In-Dev/weirkey-gate` automates access control before making changes to a pipeline using the Weirkey service. It submits a request to Weirkey, waits for approval or human intervention, and passes only if approved. If not approved within a specified timeout period, or if the job is cancelled, the request is cancelled. The action requires `api-url`, `token`, `request`, and optional parameters such as system, action, resources, duration, justification, timeout, and execute. It outputs the request ID, status, scope, and policy reasons in the job summary.
---


Version updated for **https://github.com/Worked-Fine-In-Dev/weirkey-gate** to version **v2.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/weirkey-gate) to find the latest changes.

## Action Summary

The GitHub Action `Worked-Fine-In-Dev/weirkey-gate` automates access control before making changes to a pipeline using the Weirkey service. It submits a request to Weirkey, waits for approval or human intervention, and passes only if approved. If not approved within a specified timeout period, or if the job is cancelled, the request is cancelled. The action requires `api-url`, `token`, `request`, and optional parameters such as system, action, resources, duration, justification, timeout, and execute. It outputs the request ID, status, scope, and policy reasons in the job summary.

## What's Changed

## What's Changed
* Add CONTRIBUTING.md: contributions need the Weirkey CLA in https://github.com/Worked-Fine-In-Dev/weirkey-gate/pull/7
* Require system, action and resources unless execute is true in https://github.com/Worked-Fine-In-Dev/weirkey-gate/pull/8
* Run only a uv whose checksum ships with the pinned setup-uv in https://github.com/Worked-Fine-In-Dev/weirkey-gate/pull/9
* Refuse an api-url that would send the token over plain http in https://github.com/Worked-Fine-In-Dev/weirkey-gate/pull/10
* Run setup-uv in the action's own directory and call its uv by absolute path by in https://github.com/Worked-Fine-In-Dev/weirkey-gate/pull/11
* Run the weirkey 0.4.0 CLI; point the README at v2 by in https://github.com/Worked-Fine-In-Dev/weirkey-gate/pull/12


**Full Changelog**: https://github.com/Worked-Fine-In-Dev/weirkey-gate/compare/v1.0.2...v2.0.0
