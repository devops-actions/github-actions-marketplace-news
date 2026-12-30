---
title: UserB crash-test
date: 2026-12-30 17:51:55 +00:00
tags:
  - userb-app
  - GitHub Actions
draft: false
repo: https://github.com/userb-app/crash-test
marketplace: https://github.com/marketplace/actions/userb-crash-test
version: v0.1.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The UserB crash-test action automates testing web applications by simulating user interactions, identifying potential issues such as broken buttons, missing pages, and security vulnerabilities. It tests across multiple devices and browsers to ensure compatibility and usability before launch. The tool provides a detailed report with actionable fixes and can be integrated into development workflows for continuous quality assurance.
---


Version updated for **https://github.com/userb-app/crash-test** to version **v0.1.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/userb-crash-test) to find the latest changes.

## Action Summary

The UserB crash-test action automates testing web applications by simulating user interactions, identifying potential issues such as broken buttons, missing pages, and security vulnerabilities. It tests across multiple devices and browsers to ensure compatibility and usability before launch. The tool provides a detailed report with actionable fixes and can be integrated into development workflows for continuous quality assurance.

## What's Changed

- Fewer false alarms about dead buttons. A tap that plays a sound, copies, switches the theme, changes a color or a number, or moves a carousel now counts as working.
- A button that opens a new tab with noopener could stop the whole test in 0.1.2. Fixed.
- Buttons on a page that moves by itself (clocks, live counters) are listed as not judged when there's no other sign they work.
- A dead button further down the page could pass as working. Fixed.
- Analytics that fail to load are no longer blamed on a button.
