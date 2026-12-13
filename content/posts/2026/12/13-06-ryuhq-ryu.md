---
title: Ryu for GitHub
date: 2026-12-13 06:52:52 +00:00
tags:
  - ryuhq
  - GitHub Actions
draft: false
repo: https://github.com/ryuhq/ryu
marketplace: https://github.com/marketplace/actions/ryu-for-github
version: v0.5.4
dependentsNumber: "0"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action is designed to automate the deployment and management of AI agents by deploying them in the cloud using Ryu. It helps users manage their AI deployments, handle hosting, permissions, secrets, integrations, monitoring, updates, and costs efficiently.
---


Version updated for **https://github.com/ryuhq/ryu** to version **v0.5.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ryu-for-github) to find the latest changes.

## Action Summary

This GitHub Action is designed to automate the deployment and management of AI agents by deploying them in the cloud using Ryu. It helps users manage their AI deployments, handle hosting, permissions, secrets, integrations, monitoring, updates, and costs efficiently.

## What's Changed

Built from commit [`dae4633`](https://github.com/ryuhq/ryu/commit/dae4633633f84431fcaa22401ffa2a52f7708dfd).

## Highlights

### Ryu chat installers and chat-desktop release

The /download page now ships the Ryu chat installers. chat-desktop 0.1.1 uses an explicit Ryu host list and provides sha256 files and build attestations, and the chat-desktop release process was hardened to support that delivery.

### Ramka viewer for blog, docs, and chat media

Blog posts, documentation, and chat media now open in the ramka viewer instead of the previous viewer. This gives those content types a consistent viewing experience.

### Authenticator required for money out

Money out now requires the authenticator. Enrolled accounts can buy only with the authenticator.

### Changes since `v0.5.3`

- Release version 0.5.4, replacing 0.5.3.
- On the web, the cookie banner now stays above the phone tab bar (#1590).
- The flow audit tests now follow the merged catalog lookup.
- The UI stamp check now accepts a git-archive checkout because it already holds the commit.
- The release process keeps hub workflows under the size limit and drops the dbus wording.
- The flow audit merges duplicate pages, connects features, and applies one consistent look.
- In the bot, every shortened chat title now ends in an ellipsis regardless of which limit shortened it.
- In the bot, the code copy row now sits on the language strip instead of 8px below it.
- In the bot, the two-line title properties are sorted, and the WebKit backdrop filter is removed from the copy holder too.
- In the bot, code and table copy buttons keep a 44px tap area without growing the strip, and phone chat titles take two lines.
- In the UI, the deploy-commit stamp lookup is declared.
- On the web and docs, the system theme is now the default, the table of contents stays clear of the navigation and banner, the docs phone menu is added, and the version commit is shown.
- In the bot, rename starts from the whole stored title rather than the 60-character display cut.
- Biome formatting and sorted imports are applied to the web and blocks code for the /download change.
- The bot test baselines are updated after round 3 for the 44px targets under the account menu and iPad history.
- The web landing site now uses Allo Round.
- Biome ordering and formatting are applied to the UI media viewer, and an unused suppression is removed.
- Fixed the Simplified Chinese payout step-up copy so it uses 额度 for credits.
- Updated the iPad chat visual baselines to show the 720 column.
- Changed the Desktop Linux availability note to cite the install docs instead of /download.
- Translated the payout step-up copy and changed the desktop transfer fixture to use billing.payout.
- Added paywall visual baselines for the 44px Sign out button (D#12).
- Narrowed the package icon src to a string in the docs and formatted chat media in the bot.
- Added visual baselines for the iPad column, the 1024 rail, and the account menu.
- Made the iPad chat column rule override .dockInner and measured the account trigger before the phone sheet opens.
- Allowed app.ryuhq.com and www.ryuhq.com in the chat-desktop explicit host list.
- Formatted the step-up payout change.
- Set the home link, answer copy buttons, and paywall Sign out to 44px below desktop (D#12), ran lint, and refreshed visual baselines.
- The /download page now ships the Ryu chat installers, and the chat-desktop release was hardened.
- Added an iPad layout and account menu to the bot.
- Money out now requires the authenticator, and enrolled accounts can buy only with it.
- Completed a third visual QA pass covering D#5, D#6, D#12, D#19, and the remaining items.
- Prevented drawer bodies from scrolling sideways and made the download link row fit.
- Limited bottom and top sheets to 80vh from md up so long sheets scroll.
- The 50dvh height cap now applies only to bottom drawers and sheets on phones.
- Hidden drawer and sheet titles are kept out of the layout.
- The trial button selector was reformatted with Biome.
- Paywall visual baselines were updated for the trial button copy.
- The trial offer button now says "Start the free trial" instead of repeating the heading.
- Mobile drawers and bottom sheets now stop at half the screen height.
- The rename field keeps the History row's height, and the visual baselines were refreshed.
- The release now retries Sigstore attestation, drops dbus from the macOS dependencies and ships the Island update feed.
- tar was updated to 8.1.3 for electron-builder under app-builder-lib.
- New ssh-key dependencies are held to releases that are at least 7 days old.
- ssh-key is locked to 0.7.0 and rsa 0.9.10 was removed from both Cargo lock files.
- Core now uses ssh-key 0.7.0 with rsa 0.10, resolving RUSTSEC-2023-0071.
- Every customer can now confirm a purchase, and the step-up dialog can be closed.
- The ramka viewer's CSS module now has types.
- @ramka/react is locked to 0.1.0.
- Blog, docs and chat media now open in the ramka viewer.
- The remaining blog posts were cleaned up and a favicon was committed for every link.
- Open web and docs tabs reload quietly after a deploy (#1572).
- In the greeting only the name is blue, and the light-mode sun is quieter.
- The paywall shows Pro and Max next to Teams and Business.
- Biome formatting was applied to the bot and web code.
- A rate limit no longer slows sign-in polling, and the screen says it is waiting.
- Device sign-in no longer locks users out, and the screen shows the real wait.
- The bot code was formatted, and the rename field height was adjusted.
- CSS lint work was started.
- Visual test shots were added for the History row menu and the delete dialog.
- The bot and web use Ryu brand colours and rounder corners.
- A second visual QA pass corrected visual issues on chat.ryuhq.com.
- chat-desktop 0.1.1 adds an explicit Ryu host list, pins the Tauri CLI, and provides sha256 files and build attestations.
- The star chart was updated, and CI was skipped.

**Full changelog**: https://github.com/ryuhq/ryu/compare/v0.5.3...dae4633633f84431fcaa22401ffa2a52f7708dfd

