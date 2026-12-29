---
title: aidemo Demo Video
date: 2026-12-29 11:56:28 +00:00
tags:
  - tandryukha
  - GitHub Actions
draft: false
repo: https://github.com/tandryukha/aidemo
marketplace: https://github.com/marketplace/actions/aidemo-demo-video
version: v0.20.7
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  aidemo is a technical documentation assistant designed to automate the creation of high-quality demo videos. It uses an AI-powered agent to record and edit video demonstrations, ensuring accurate, synchronized audio, text captions, and auto-zoom functionality. This action streamlines the process of creating demo videos for developers by allowing them to focus on writing content rather than recording and editing video content manually.
---


Version updated for **https://github.com/tandryukha/aidemo** to version **v0.20.7**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aidemo-demo-video) to find the latest changes.

## Action Summary

aidemo is a technical documentation assistant designed to automate the creation of high-quality demo videos. It uses an AI-powered agent to record and edit video demonstrations, ensuring accurate, synchronized audio, text captions, and auto-zoom functionality. This action streamlines the process of creating demo videos for developers by allowing them to focus on writing content rather than recording and editing video content manually.

## What's Changed

- fix: `waitFor` and `assert` return as soon as the element is visible, instead of waiting on Playwright's slower check (#113)
- fix: `assert` with `textMatches` reads the match that is on screen, not a hidden copy earlier in the page. An assert that only passed on hidden text now fails (#113)
- feat: `native-record` warns when a scene's clip is under 1 s or almost nothing moves in it (#99)
- docs: system surfaces Maestro can't drive (share sheet, notifications, Lock Screen)
- deps: Playwright 1.66, OpenAI SDK 7.82, MCP SDK 2.6, commander 15.1, re2js 2.13; security advisories in the dev and CI lockfiles cleared

## What's Changed
* chore(agents): set autoCompactWindow to 300k for cloud sessions by @tandryukha in https://github.com/tandryukha/aidemo/pull/100


**Full Changelog**: https://github.com/tandryukha/aidemo/compare/v0.20.6...v0.20.7
