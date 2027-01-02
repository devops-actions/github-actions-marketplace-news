---
title: "Runner Telemetry Action"
date: 2027-01-02 09:23:35 +00:00
tags:
  - "tsviz"
  - GitHub Actions
draft: false
repo: "https://github.com/tsviz/actions-runner-telemetry"
marketplace: "https://github.com/marketplace/actions/runner-telemetry-action"
version: "v1.8.0"
dependentsNumber: "8"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub Action helps developers monitor and optimize their GitHub Actions workflows by providing real-time metrics, detailed process breakdowns, cost analysis, runner recommendations, step-by-step breakdowns, and a health grade. It automates the visibility of resource utilization, helping users understand if their jobs are running efficiently and making informed decisions about runner configurations."
---


Version updated for **https://github.com/tsviz/actions-runner-telemetry** to version **v1.8.0**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/runner-telemetry-action) to find the latest changes.

## Action Summary

This GitHub Action helps developers monitor and optimize their GitHub Actions workflows by providing real-time metrics, detailed process breakdowns, cost analysis, runner recommendations, step-by-step breakdowns, and a health grade. It automates the visibility of resource utilization, helping users understand if their jobs are running efficiently and making informed decisions about runner configurations.

## What's Changed

## What is new
- Optional Runner Optimization Advisor compares independent runs of matching workloads and proposes smaller allowlisted runners to benchmark.
- New optional workload-key input and additive telemetry summary metadata. Existing modes, outputs, reports, and artifact uploads remain unchanged.
- Conservative checks exclude retries, conflicting duplicates, mismatched platforms, short collections, and unsafe CPU or memory projections.
- Read-only manual history workflow and explicitly labeled synthetic demo. No automatic workflow changes, runner provisioning, PRs, benchmarking, or measured savings claims.

## Compatibility and validation
No workflow changes are required for existing telemetry users. The advisor requires explicit execution and candidate configuration. Custom strict JSON consumers should allow the new additive metadata fields.

Local validation: 59 Python tests, four artifact/archive regression tests, and a clean distributable rebuild.

Exact-commit release gates passed:
- Telemetry E2E: https://github.com/tsviz/actions-runner-telemetry/actions/runs/53205344883 (Linux, Windows, macOS, and all 15 uploaded report files).
- Functional tests: https://github.com/tsviz/actions-runner-telemetry/actions/runs/53205404567 (basic usage, disabled mode, step markers, snapshot mode, and all three platforms).

The v1 and latest aliases now point to the validated v1.8.0 commit, 381c06eafb77d01dbdf87b8f95944c91ab3de1a7. Existing full-version tags remain immutable.
