---
title: XploitScan Security Scanner
date: 2026-12-31 17:50:04 +00:00
tags:
  - bgage72590
  - GitHub Actions
draft: false
repo: https://github.com/bgage72590/xploitscan-action
marketplace: https://github.com/marketplace/actions/xploitscan-security-scanner
version: v1.11.8
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The XploitScan Security Scanner GitHub Action automates security scanning of code repositories to identify potential vulnerabilities using AI-generated content from tools like Cursor, Lovable, Bolt, Replit, and others. It provides a comprehensive scan with 223 security rules and generates SARIF output for integration into the GitHub Security tab. The action outputs PR comments detailing security grades and summaries, with configurable fail thresholds to block merges on critical or high findings. Additionally, it includes an optional AI false-positive filter using Claude Haiku to reduce noise in CI runs.
---


Version updated for **https://github.com/bgage72590/xploitscan-action** to version **v1.11.8**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/xploitscan-security-scanner) to find the latest changes.

## Action Summary

The XploitScan Security Scanner GitHub Action automates security scanning of code repositories to identify potential vulnerabilities using AI-generated content from tools like Cursor, Lovable, Bolt, Replit, and others. It provides a comprehensive scan with 223 security rules and generates SARIF output for integration into the GitHub Security tab. The action outputs PR comments detailing security grades and summaries, with configurable fail thresholds to block merges on critical or high findings. Additionally, it includes an optional AI false-positive filter using Claude Haiku to reduce noise in CI runs.

## What's Changed

Pins xploitscan CLI 1.19.6, up from 1.19.4 in v1.11.7.

This release brings fewer false alarms, additional detection, and faster handling of difficult files. Overlapping findings on the same line are deducted once when the Action calculates its grade. The README also adds links to the Terms of Service and Privacy Policy and a notice about Paid Rules.

The CLI and MCP server packages on npm are MIT-licensed; the source repo is private, and the paid rules and hosted service are proprietary.

