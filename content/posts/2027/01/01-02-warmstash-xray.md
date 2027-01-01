---
title: WarmStash X-Ray
date: 2027-01-01 02:09:40 +00:00
tags:
  - warmstash
  - GitHub Actions
draft: false
repo: https://github.com/warmstash/xray
marketplace: https://github.com/marketplace/actions/warmstash-x-ray
version: v1.5.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  WarmStash X-Ray is a fail-open Linux flight recorder that automatically generates a visual `$GITHUB_STEP_SUMMARY` and structured `xray-report.json` on every run. It supports GitHub-hosted, AWS CodeBuild, Kubernetes ARC, and self-hosted Linux containers, providing a detailed view of CPU/RAM/PSI/IO timeline, per-step waterfall with bottleneck badges, Amdahl 0.0s ceiling breakdown, and actionable findings.
---


Version updated for **https://github.com/warmstash/xray** to version **v1.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/warmstash-x-ray) to find the latest changes.

## Action Summary

WarmStash X-Ray is a fail-open Linux flight recorder that automatically generates a visual `$GITHUB_STEP_SUMMARY` and structured `xray-report.json` on every run. It supports GitHub-hosted, AWS CodeBuild, Kubernetes ARC, and self-hosted Linux containers, providing a detailed view of CPU/RAM/PSI/IO timeline, per-step waterfall with bottleneck badges, Amdahl 0.0s ceiling breakdown, and actionable findings.

## What's Changed

## What's Changed
* feat: pin binary checksums, default IMDS off, add CodeBuild/ARC, SECURITY.md & OpenSSF Scorecard by @boazberman in https://github.com/warmstash/xray/pull/6
* ci(codeql): use build-mode: none for Rust analysis by @boazberman in https://github.com/warmstash/xray/pull/7
* ci(fuzz): add cargo-fuzz targets for argv redactor and /proc parsers by @boazberman in https://github.com/warmstash/xray/pull/8
* fix(release): fix regex group index in release.yml by @boazberman in https://github.com/warmstash/xray/pull/9

## New Contributors
* @boazberman made their first contribution in https://github.com/warmstash/xray/pull/6

**Full Changelog**: https://github.com/warmstash/xray/compare/v1.4.4...v1.5.0
