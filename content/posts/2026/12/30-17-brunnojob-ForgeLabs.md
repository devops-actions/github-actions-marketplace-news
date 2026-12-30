---
title: ForgeLabs CI Evidence
date: 2026-12-30 17:39:58 +00:00
tags:
  - brunnojob
  - GitHub Actions
draft: false
repo: https://github.com/brunnojob/ForgeLabs
marketplace: https://github.com/marketplace/actions/forgelabs-ci-evidence
version: v1.3.1
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of turning a failed check into a source-linked investigation by opening a public run in your browser to inspect its annotations, write down what to verify, and export evidence. It helps identify issues by providing direct links to files and lines when possible, or reports limitations if no location information is available. The action does not guess a source location from a red status and checks permissions for read access to the workflow and checks to ensure accurate annotations are read.
---


Version updated for **https://github.com/brunnojob/ForgeLabs** to version **v1.3.1**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/forgelabs-ci-evidence) to find the latest changes.

## Action Summary

This GitHub Action automates the process of turning a failed check into a source-linked investigation by opening a public run in your browser to inspect its annotations, write down what to verify, and export evidence. It helps identify issues by providing direct links to files and lines when possible, or reports limitations if no location information is available. The action does not guess a source location from a red status and checks permissions for read access to the workflow and checks to ensure accurate annotations are read.

## What's Changed

The inspection guide now explains how to interpret a run with zero failed jobs and when to inspect its individual checks.

Thanks to @sep-zxy for contributing to this release. Further contributions are welcome.

