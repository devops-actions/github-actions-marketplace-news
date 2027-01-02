---
title: "Hardware Truth DRC"
date: 2027-01-02 03:04:56 +00:00
tags:
  - "mohammedwessam2007"
  - GitHub Actions
draft: false
repo: "https://github.com/mohammedwessam2007/hardware-truth-drc"
marketplace: "https://github.com/marketplace/actions/hardware-truth-drc"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action automates the detection of electrical design hazards and firmware safety defects in KiCad schematics, BOM sourcing data, and embedded firmware files before hardware release. It checks for voltage-domain mismatches, missing components, unbounded buffer operations, hardcoded credentials, ISR safety gaps, and watchdog-blocking waits. The action outputs SARIF 2.1.0 reports for code scanning dashboards and provides finding counts to downstream release gates, while using pure Node.js 22 without external dependencies or network access."
---


Version updated for **https://github.com/mohammedwessam2007/hardware-truth-drc** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hardware-truth-drc) to find the latest changes.

## Action Summary

This GitHub Action automates the detection of electrical design hazards and firmware safety defects in KiCad schematics, BOM sourcing data, and embedded firmware files before hardware release. It checks for voltage-domain mismatches, missing components, unbounded buffer operations, hardcoded credentials, ISR safety gaps, and watchdog-blocking waits. The action outputs SARIF 2.1.0 reports for code scanning dashboards and provides finding counts to downstream release gates, while using pure Node.js 22 without external dependencies or network access.

## What's Changed

Initial release of Hardware Truth DRC, a GitHub Action for reviewing KiCad design-rule checks in your own hardware project.

- Includes bundled clean and regression fixtures.
- Hosted Self-test workflow passed on main.
- Automated findings do not replace professional hardware verification or safety sign-off.

See the repository README for supported scope and configuration.
