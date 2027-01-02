---
title: "WebScout security scan"
date: 2027-01-02 09:31:07 +00:00
tags:
  - "Yashvardhan0505"
  - GitHub Actions
draft: false
repo: "https://github.com/Yashvardhan0505/webscout-agent"
marketplace: "https://github.com/marketplace/actions/webscout-security-scan"
version: "v0.8.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "WebScout Agent is a tool that scans websites owned by the user to identify and report security vulnerabilities. It provides plain code-based testing for findings, with an optional AI component for further analysis. The action automates the scanning process, showing evidence for each finding and offering fixes for review. It can scan small deliberately broken sites or any website after proving ownership through DNS TXT records or file uploads."
---


Version updated for **https://github.com/Yashvardhan0505/webscout-agent** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/webscout-security-scan) to find the latest changes.

## Action Summary

WebScout Agent is a tool that scans websites owned by the user to identify and report security vulnerabilities. It provides plain code-based testing for findings, with an optional AI component for further analysis. The action automates the scanning process, showing evidence for each finding and offering fixes for review. It can scan small deliberately broken sites or any website after proving ownership through DNS TXT records or file uploads.

## What's Changed

A new design for the Windows app, a dark mode, and a scanner fix.

## New
- **Dark mode.** The Windows app follows your Windows setting until you choose with the button at the top.

## Changed
- **New design for the Windows app:** a guided start page, live progress while a scan runs, a count of problems by severity, and a layout that adapts to small windows. Motion is off when Windows animations are off.

## Fixed
- API addresses written in a script after a host placeholder, such as `${host}/search?q=`, are now tested. Before, they were skipped, so the SQL injection in Juice Shop 20.5.0 was missed.

**Windows app:** download `WebScout-Setup.exe` below.

**Full changelog:** https://github.com/Yashvardhan0505/webscout-agent/compare/v0.7.0...v0.8.0

