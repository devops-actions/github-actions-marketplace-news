---
title: WebScout security scan
date: 2027-01-01 17:19:43 +00:00
tags:
  - Yashvardhan0505
  - GitHub Actions
draft: false
repo: https://github.com/Yashvardhan0505/webscout-agent
marketplace: https://github.com/marketplace/actions/webscout-security-scan
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action is designed to scan websites owned by the user and identify security vulnerabilities using a combination of plain code checks and AI-assisted evaluations. It provides an easy-to-use interface for developers to perform security audits directly from their terminal, helping them ensure the safety and integrity of their web applications.
---


Version updated for **https://github.com/Yashvardhan0505/webscout-agent** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/webscout-security-scan) to find the latest changes.

## Action Summary

This GitHub Action is designed to scan websites owned by the user and identify security vulnerabilities using a combination of plain code checks and AI-assisted evaluations. It provides an easy-to-use interface for developers to perform security audits directly from their terminal, helping them ensure the safety and integrity of their web applications.

## What's Changed

The GitHub Action now does a proper gentle check of your site, not only its headers.

## New
- **`webscout scan --gentle`** also looks for exposed files, leaked keys and unsafe cookies on every page it finds. It sends no attack-style tests.
- A gentle scan that breaks off exits with an error, so a site that is down never looks like a pass.

## Changed
- **The GitHub Action runs these gentle checks.** Before, it checked only headers, CORS and known-vulnerable software on the start page, so a build that passed before may now fail.

The Action does not test for XSS, SQL injection or other attacks. A passing build does not mean a site is safe; use `webscout engage` for those checks.

**Full changelog:** https://github.com/Yashvardhan0505/webscout-agent/compare/v0.6.1...v0.7.0

