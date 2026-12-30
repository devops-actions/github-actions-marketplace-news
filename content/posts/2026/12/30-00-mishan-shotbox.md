---
title: shotbox sealed sessions
date: 2026-12-30 00:17:45 +00:00
tags:
  - mishan
  - GitHub Actions
draft: false
repo: https://github.com/mishan/shotbox
marketplace: https://github.com/marketplace/actions/shotbox-sealed-sessions
version: v0.13.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `shotbox` action automates various tasks involving GUI testing, including capturing screenshots and recording video of applications with accessibility features. It supports Windows and Linux environments using the X11 or Wayland display servers, and can be used to test web pages with Playwright. The action is designed to help identify accessibility issues and performance bottlenecks in software interfaces.
---


Version updated for **https://github.com/mishan/shotbox** to version **v0.13.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shotbox-sealed-sessions) to find the latest changes.

## Action Summary

The `shotbox` action automates various tasks involving GUI testing, including capturing screenshots and recording video of applications with accessibility features. It supports Windows and Linux environments using the X11 or Wayland display servers, and can be used to test web pages with Playwright. The action is designed to help identify accessibility issues and performance bottlenecks in software interfaces.

## What's Changed

shotbox can now test web pages, not only programs with a window.

**Web pages (Node package, with Playwright)**
- `layout` and `sweep` find what's cut off, covered, overlapping, too small or too faint, at each width, theme and text size.
- `spots` and `taps` tell what a press or a tap really does.
- `shoot` and `beforeAfter` make one page of what a change did to every screen.
- `flows` draws a feature's screens and the ways between them.

**The same steps in many browsers**
- `shotbox walk` takes them in each browser, with a picture of each step.
- `shotbox target` lends a test a clean Android phone, a real one plugged in by USB, or a sealed browser on this machine.
- `shotbox findings` makes one page of what testing found, and `shotbox replay` says whether each finding is fixed.

**Programs with a window**
- `shotbox check` reports names, contrast and Tab order in one go.
- `click --expect-change` fails if a click changes nothing.
- `a11y lint`, `a11y contrast` and `flicker` can look again at a saved run, with no session.
- Many fixes, among them drag and drop in GTK 4, sessions under WSL, and repeated keys in SDL programs.

**When upgrading:** lint and contrast lines no longer show what's typed in a web page's field, and `--usage` may put programs under another systemd slice.

Everything, in detail: https://github.com/mishan/shotbox/blob/v0.13.0/CHANGELOG.md

