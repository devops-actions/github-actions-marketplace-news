---
title: Release Gate for Model Evals
date: 2026-12-08 22:37:17 +00:00
tags:
  - zuhalsicim
  - GitHub Actions
draft: false
repo: https://github.com/zuhalsicim/release-gate
marketplace: https://github.com/marketplace/actions/release-gate-for-model-evals
version: v1.1.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates model release decisions by comparing new model evaluations against a baseline using a statistical sign test and paired Tango score intervals, providing outputs like "ship", "hold", or "cannot tell". It can be used in pull-request workflows to gate model changes. The tool uses a zero-dependency CLI and a web app for real results and decision-making based on benchmark data.
---


Version updated for **https://github.com/zuhalsicim/release-gate** to version **v1.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/release-gate-for-model-evals) to find the latest changes.

## Action Summary

This GitHub Action automates model release decisions by comparing new model evaluations against a baseline using a statistical sign test and paired Tango score intervals, providing outputs like "ship", "hold", or "cannot tell". It can be used in pull-request workflows to gate model changes. The tool uses a zero-dependency CLI and a web app for real results and decision-making based on benchmark data.

## What's Changed

## What's Changed
* Bump uvicorn from 0.32.1 to 0.54.0 in the python group across 1 directory by @dependabot[bot] in https://github.com/zuhalsicim/release-gate/pull/2
* Trigger CI workflow on pull requests by @zuhalsicim in https://github.com/zuhalsicim/release-gate/pull/19
* Add an exact non-inferiority decision beside ship, hold, and cannot tell by @nubabanu in https://github.com/zuhalsicim/release-gate/pull/16
* Point README CLI example at committed data directory by @zuhalsicim in https://github.com/zuhalsicim/release-gate/pull/20
* Bump uvicorn from 0.54.0 to 0.55.0 in the python group by @dependabot[bot] in https://github.com/zuhalsicim/release-gate/pull/15
* Bump FastAPI to 0.165.2 by @nubabanu in https://github.com/zuhalsicim/release-gate/pull/21
* Add a private place to report a vulnerability by @nubabanu in https://github.com/zuhalsicim/release-gate/pull/22
* License the project under Apache 2.0 by @nubabanu in https://github.com/zuhalsicim/release-gate/pull/23
* Fail the build on unused code and copied blocks by @nubabanu in https://github.com/zuhalsicim/release-gate/pull/25
* Raise a beta that does not converge by @nubabanu in https://github.com/zuhalsicim/release-gate/pull/26

## New Contributors
* @dependabot[bot] made their first contribution in https://github.com/zuhalsicim/release-gate/pull/2
* @nubabanu made their first contribution in https://github.com/zuhalsicim/release-gate/pull/16

**Full Changelog**: https://github.com/zuhalsicim/release-gate/compare/v1.1.0...v1.1.1
