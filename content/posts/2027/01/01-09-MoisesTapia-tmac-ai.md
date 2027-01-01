---
title: TMAC – Threat Modeling as Code
date: 2027-01-01 09:46:54 +00:00
tags:
  - MoisesTapia
  - GitHub Actions
draft: false
repo: https://github.com/MoisesTapia/tmac-ai
marketplace: https://github.com/marketplace/actions/tmac-threat-modeling-as-code
version: v2.6.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  TMAC automates threat modeling across various infrastructure as code (IaC) formats, using a pluggable rule engine. It analyzes STRIDE risks and identifies new threats introduced by a Terraform plan, rendering diagrams and generating reports in multiple formats. The VSCode extension provides inline diagnostics for easier threat identification during development.
---


Version updated for **https://github.com/MoisesTapia/tmac-ai** to version **v2.6.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tmac-threat-modeling-as-code) to find the latest changes.

## Action Summary

TMAC automates threat modeling across various infrastructure as code (IaC) formats, using a pluggable rule engine. It analyzes STRIDE risks and identifies new threats introduced by a Terraform plan, rendering diagrams and generating reports in multiple formats. The VSCode extension provides inline diagnostics for easier threat identification during development.

## What's Changed

## Security
- `tmac export pytm`: resource names, types, labels and descriptions from a scanned repository could inject Python code into the generated script.
- `tmac ci --format all` could exit 0 without scanning anything on a pull-request checkout. It now fails when it cannot compute the diff.
- GitHub Action and release workflows no longer interpolate inputs into shell scripts.
- The PyPI publish action is pinned to a commit SHA.

## Fixes
- Rules with two conditions (NSG, Security Group, RBAC and others) now require both in the same block, removing false positives.
- `tmac ci`: base branch resolves through `origin/`; `--dir <subdirectory>` and non-ASCII file names are scanned.
- Helm: `# tmac:ignore` comments are honoured; list values and `quote` render valid YAML.
- GitHub Action: format aliases, full scan on non-PR events, `findings-count`, custom `output` path.
- CI templates (Azure, CodeBuild, Jenkins, GitLab): git refs, full clone, exit code and PR comment variables.
- `tmac plan` with a missing plan file exits 3.

## Behavior changes
Pipelines that passed before may now fail: pull-request scans report findings they missed, `--format all` without valid refs exits 3, and `push` events in the Action run a full scan.

