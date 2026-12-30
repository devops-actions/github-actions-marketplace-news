---
title: VATA Sentinel MCP Pre-Deployment Check
date: 2026-12-30 19:01:36 +00:00
tags:
  - LHMisme420
  - GitHub Actions
draft: false
repo: https://github.com/LHMisme420/vata-sentinel
marketplace: https://github.com/marketplace/actions/vata-sentinel-mcp-pre-deployment-check
version: v0.9.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  VATA Sentinel is a tool designed to evaluate and sign evidence about MCP (Multicloud Provider Access) or AI agent incidents. It processes incident data such as scanner reports and traffic logs, weighs the evidence, and produces a signed report with verifiable claims. The GitHub Action version automates the static scanning process, while the command-line tool provides comprehensive investigation capabilities to weigh evidence and generate signed reports.
---


Version updated for **https://github.com/LHMisme420/vata-sentinel** to version **v0.9.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vata-sentinel-mcp-pre-deployment-check) to find the latest changes.

## Action Summary

VATA Sentinel is a tool designed to evaluate and sign evidence about MCP (Multicloud Provider Access) or AI agent incidents. It processes incident data such as scanner reports and traffic logs, weighs the evidence, and produces a signed report with verifiable claims. The GitHub Action version automates the static scanning process, while the command-line tool provides comprehensive investigation capabilities to weigh evidence and generate signed reports.

## What's Changed

VATA Sentinel v0.9.0: adds artifact-bound security verdicts (#12), offline agent configuration integrity checks (#13), offline patched-claim verification and combined deployment evidence packs (#14), and raises platform dependency floors to mcp-authscan>=1.1.62 and mcp-siu>=0.29.0. Includes wheel, source distribution, and SHA-256 manifest. See CHANGELOG.md.
