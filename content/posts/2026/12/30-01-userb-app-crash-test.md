---
title: UserB crash-test
date: 2026-12-30 01:42:10 +00:00
tags:
  - userb-app
  - GitHub Actions
draft: false
repo: https://github.com/userb-app/crash-test
marketplace: https://github.com/marketplace/actions/userb-crash-test
version: v0.1.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The UserB crash-test action automates testing web applications by simulating user interactions and identifying issues before they affect users. It tests various aspects such as security, functionality, performance, and accessibility on multiple devices and screen sizes. The tool provides a concise report with actionable fixes and can compare results over time to track improvements.
---


Version updated for **https://github.com/userb-app/crash-test** to version **v0.1.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/userb-crash-test) to find the latest changes.

## Action Summary

The UserB crash-test action automates testing web applications by simulating user interactions and identifying issues before they affect users. It tests various aspects such as security, functionality, performance, and accessibility on multiple devices and screen sizes. The tool provides a concise report with actionable fixes and can compare results over time to track improvements.

## What's Changed

- Anything a tapped button tries to send is now blocked in the browser. In 0.1.0 and 0.1.1, a button outside a form (like "Add to cart") could send a request. If you ran those on a live site, check it for test records.
- Counts every button and taps all the ones it safely can, instead of up to 5 per page. The report says how many were tapped and why the rest weren't.
- Taps "Buy", "Pay" and "Sign up" to see whether they respond, without buying or creating anything.
- Buttons that open a new tab or a dialog are no longer reported as dead.
