---
title: Supercov Coverage Comment
date: 2026-12-18 07:08:05 +00:00
tags:
  - supercorp-ai
  - GitHub Actions
draft: false
repo: https://github.com/supercorp-ai/supercov
marketplace: https://github.com/marketplace/actions/supercov-coverage-comment
version: v5.2.4
dependentsNumber: "3"
actionType: Node
nodeVersion: 24
actionSummary: |
  Supercov is an open-source CLI that automates code verification by identifying uncovered test cases and security risks within coding projects. It provides a simple command-line interface to measure code quality and identify areas for improvement, helping developers ensure their code meets best practices and security standards without the need for extensive setup or configuration.
---


Version updated for **https://github.com/supercorp-ai/supercov** to version **v5.2.4**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/supercov-coverage-comment) to find the latest changes.

## Action Summary

Supercov is an open-source CLI that automates code verification by identifying uncovered test cases and security risks within coding projects. It provides a simple command-line interface to measure code quality and identify areas for improvement, helping developers ensure their code meets best practices and security standards without the need for extensive setup or configuration.

## What's Changed

**Fixed**

- If Supercov upgrades between test jobs and the merge job, `supercov merge`
  can now combine compatible shards without rerunning the tests. For example,
  5.2.4 can merge a suite recorded entirely with 5.2.2.
- Changes to another language's runtime files or to report formatting no
  longer invalidate compatible shards. If two shards use incompatible
  instrumentation, the merge stops and names both runs and their versions.
  Use the same Supercov version for all jobs that record shards.

