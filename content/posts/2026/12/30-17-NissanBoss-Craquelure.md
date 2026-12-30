---
title: Craquelure Fuzzer
date: 2026-12-30 17:48:57 +00:00
tags:
  - NissanBoss
  - GitHub Actions
draft: false
repo: https://github.com/NissanBoss/Craquelure
marketplace: https://github.com/marketplace/actions/craquelure-fuzzer
version: v0.9.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Craquelure is a JavaScript library fuzzer that finds bugs in npm packages by fuzzing them without needing to write a harness, specifically focusing on prototype pollution and ReDoS vulnerabilities. It also detects command injection, code injection, and path traversal vulnerabilities in published npm packages.
---


Version updated for **https://github.com/NissanBoss/Craquelure** to version **v0.9.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/craquelure-fuzzer) to find the latest changes.

## Action Summary

Craquelure is a JavaScript library fuzzer that finds bugs in npm packages by fuzzing them without needing to write a harness, specifically focusing on prototype pollution and ReDoS vulnerabilities. It also detects command injection, code injection, and path traversal vulnerabilities in published npm packages.

## What's Changed

Two kinds of bug that the search could walk past, in 0.8.0 and 0.9.0 too.

**Memory kept from short inputs.** What a few bytes leave behind on each call is under the limit that tells a leak from noise, so a leak was only seen when a longer input came along. A short input is now tried again repeated up to 64 bytes. On a planted leak, 37 of 40 runs find it within 4 seconds, up from 16 of 40, and 20 runs on a package with honest caches and counters report none.

**Growth cut short by a hang.** When an input took longer than `--timeout` while its growth was being measured, the finding stayed as `slow` and the next try could come after the time was up. It is now measured again at once, and shows as `complexity` with its curve.

The README now says which versions its figures come from. They are not measured again for each release.

