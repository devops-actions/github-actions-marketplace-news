---
title: mobile-thennow
date: 2027-01-01 10:16:09 +00:00
tags:
  - msr2604
  - GitHub Actions
draft: false
repo: https://github.com/msr2604/mobile-thennow
marketplace: https://github.com/marketplace/actions/mobile-thennow
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  thennow automates the process of reviewing changes made in pull requests by identifying screens they touch, recording their initial state before and after, and providing a detailed comparison as a comment on GitHub. This helps developers quickly understand what visual changes are introduced or removed without manually inspecting each screen.
---


Version updated for **https://github.com/msr2604/mobile-thennow** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mobile-thennow) to find the latest changes.

## Action Summary

thennow automates the process of reviewing changes made in pull requests by identifying screens they touch, recording their initial state before and after, and providing a detailed comparison as a comment on GitHub. This helps developers quickly understand what visual changes are introduced or removed without manually inspecting each screen.

## What's Changed


- When the explorer says it has reached a screen, a second look checks it: one more model call, which sees the screenshot and the screen's code but not the way there. Only a clear yes counts. Before, a wrong "done" was recorded, compared, and saved for later runs. Paths saved by older versions are checked the first time they are used.
- A control screen whose saved path is broken is reported as not reached. It no longer starts a search with the model.
- New result: **change not in view**. The right screen was reached and looks the same, but the part the change touches was not in the picture. The search first tries to bring it into view. On a saved path the picture is checked again in every run, with one model call for each screen. A screen the app opens on is not checked this way yet.
- Sample data: `thennow state` saves an app's files from an emulator or simulator, and `--state` puts them back before every recording, so lists are not empty.
- Taps that accept terms, grant access, sign up, buy or send are now refused in code, for the model's taps and for saved paths. Some screens behind such a button are now reported as not reached. Only English words are known.
- A screen where only one part keeps moving is compared without that part. Before, the whole screen was not compared.
- Scrolls stop at the same place every time, so scrolled screens can be compared. A small message box that appears late is closed once.
- A pull request merged by rebasing is compared with the commit before its first one, not with its own second-last commit.
- More projects build without flags: app modules named through a version catalog, variants the build file does not show, one APK per processor type, Xcode projects in deeper folders, more schemes, iPhone apps with a watch app or an App Clip, and Flutter versions set at the top of the repository.
- A failed build leaves a report that says so.
- `--avd` also names the simulator for iOS.
- On GitHub's Macs the iPhone simulator can take more than 4 minutes to start. thennow now waits up to 10 before it gives up.
- The GitHub Action is safer: Python no longer picks up files from the pull request's folder, and the actions it uses are pinned to exact commits.


Update: `pip install -U mobile-thennow`. On GitHub Actions, `@v1` picks it up by itself.

