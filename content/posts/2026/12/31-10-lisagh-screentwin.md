---
title: ScreenTwin
date: 2026-12-31 10:52:13 +00:00
tags:
  - lisagh
  - GitHub Actions
draft: false
repo: https://github.com/lisagh/screentwin
marketplace: https://github.com/marketplace/actions/screentwin
version: v0.7.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  ScreenTwin is a free, open-source tool that checks whether the same labels and colors appear on websites, iOS apps, and Android devices. It automates the process of comparing visual elements across different platforms to catch discrepancies in branding or design. This tool helps prevent inconsistencies in product design and ensures consistent user experiences across various channels.
---


Version updated for **https://github.com/lisagh/screentwin** to version **v0.7.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/screentwin) to find the latest changes.

## Action Summary

ScreenTwin is a free, open-source tool that checks whether the same labels and colors appear on websites, iOS apps, and Android devices. It automates the process of comparing visual elements across different platforms to catch discrepancies in branding or design. This tool helps prevent inconsistencies in product design and ensures consistent user experiences across various channels.

## What's Changed

Compare your iOS and Android apps with each other, with one command.

## New

**Compare two apps.** Give the link that opens the screen in each app:

```bash
npx screentwin check "Login: ios:myapp://login android:myapp://login" --ios-app com.example.app --android-app com.example.app
```

It opens the screen in the iOS Simulator and the Android emulator, and compares labels with the same words. Before, one side had to be a web page. It needs a Mac.

- `--ios-app` and `--android-app` accept the identifier of an app that is already installed, or a built `.app` or `.apk`.
- Both apps are shown in their light theme, unless you add `--theme dark`.

**Fail a script when screenshots differ.** `compare` now has `--fail-on`:

```bash
npx screentwin compare ios-screens android-screens --fail-on differences,broken-text
```

It exits with 1 on a difference or broken text, and also when a screen has no matching label or no partner. Without the option, `compare` works as before.

**For Claude Code and Codex.** The `check` skill now tells the assistant to use this command instead of writing its own capture script.

## Good to know

- Comparing two apps has been tried on a small test app, not yet on a large one.
- The GitHub Action still compares a website with one app at a time.
- ScreenTwin does not sign in for you.
- If it reports something wrong, please open an issue.

