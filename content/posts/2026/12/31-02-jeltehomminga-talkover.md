---
title: TalkOver walk
date: 2026-12-31 02:06:02 +00:00
tags:
  - jeltehomminga
  - GitHub Actions
draft: false
repo: https://github.com/jeltehomminga/talkover
marketplace: https://github.com/marketplace/actions/talkover-walk
version: v0.15.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  TalkOver automates the process of walking a user interface (UI) using VoiceOver or TalkBack screen readers and captures the spoken descriptions of each UI element. This tool is useful for developers to ensure that their applications are accessible and understand how users with disabilities interact with them. By capturing these descriptions in JSON format, it allows for automated testing, debugging, and documentation purposes.
---


Version updated for **https://github.com/jeltehomminga/talkover** to version **v0.15.1**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/talkover-walk) to find the latest changes.

## Action Summary

TalkOver automates the process of walking a user interface (UI) using VoiceOver or TalkBack screen readers and captures the spoken descriptions of each UI element. This tool is useful for developers to ensure that their applications are accessible and understand how users with disabilities interact with them. By capturing these descriptions in JSON format, it allows for automated testing, debugging, and documentation purposes.

## What's Changed


### Fixed

- `--help` and `-h` work after a command too, such as `npx talkover walk --help`, on iOS and on Android: the same help as `talkover --help`, with exit code 0. They look for no device and need no Xcode and no Android SDK. Before, they were an unknown option.
- The usage after a wrong option, and the help of `bin/talkover`, say `talkover walk` in place of the whole path of a script.


