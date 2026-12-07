---
title: cipulse CI speed audit
date: 2026-12-07 06:57:28 +00:00
tags:
  - techvaness
  - GitHub Actions
draft: false
repo: https://github.com/techvaness/CiPulse
marketplace: https://github.com/marketplace/actions/cipulse-ci-speed-audit
version: v0.3.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  cipulse is a tool that measures the performance of GitHub Actions and GitLab CI pipelines. It helps identify bottlenecks by splitting jobs into waiting, setup, running, and teardown phases, then checks these against clear budgets. It provides p50 and p95 metrics to measure job speed accurately. The action suggests removing waste by identifying slowest steps and suggesting fixes for exceeding budgeted times.
---


Version updated for **https://github.com/techvaness/CiPulse** to version **v0.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cipulse-ci-speed-audit) to find the latest changes.

## Action Summary

cipulse is a tool that measures the performance of GitHub Actions and GitLab CI pipelines. It helps identify bottlenecks by splitting jobs into waiting, setup, running, and teardown phases, then checks these against clear budgets. It provides p50 and p95 metrics to measure job speed accurately. The action suggests removing waste by identifying slowest steps and suggesting fixes for exceeding budgeted times.

## What's Changed

## cipulse is now a GitHub Action

An honest CI speed audit, on a schedule. cipulse splits every job into waiting, setup and running, checks p50 and p95 against clear budgets, and gives you the fix for each finding. It never suggests checking less: no retries, no skipped tests, no `continue-on-error`.

### Quick start

```yaml
name: CI speed
on:
  schedule: [{ cron: '0 7 * * 1' }]
  workflow_dispatch:
permissions:
  contents: read
  actions: read
  issues: write
jobs:
  cipulse:
    runs-on: ubuntu-latest
    steps:
      - uses: techvaness/CiPulse@v0
        with:
          workflow: ci.yml

Every run

- Writes the full report to the job summary: p50 and p95 per trigger and per job, the slowest job step by step, where the time goes, and an estimated bill.
- Adds an annotation for every FAIL and WARN finding.
- Sets outputs pr-p50, pr-p95, fails, warns, and paths to full JSON and HTML reports for actions/upload-artifact.
- Keeps one issue per workflow: it opens when the pull request p95 is more than 50% over its 2 minute budget, is updated on every run, and closes itself once p95 is back. Use issue: fail to track any failing finding, or issue: never.

What it checks

Budgets (PR result p50 1m and p95 2m, waiting 5s, setup 15s, slowest job 35s), repeated installs, long poles, missing cancel-in-progress, missing dependency caches, needless full clones, forced serial tests, and the honesty rules: continue-on-error on checks, retries, and padded timeouts.

Safe by design

Runs on Node 24 from one bundled file, with no install at run time. Talks only to api.github.com, sends no telemetry, never prints the token, and escapes hostile job names in every output.

Also on npm: npx cipulse · Full docs in the README · Changelog
