---
title: Zodiac Dev Card Gist
date: 2026-12-08 14:38:22 +00:00
tags:
  - seuthootDev
  - GitHub Actions
draft: false
repo: https://github.com/seuthootDev/github-readme-zodiac
marketplace: https://github.com/marketplace/actions/zodiac-dev-card-gist
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action generates a personalized zodiac-themed profile card for your GitHub README based on your username and birthdate. It automates the process of displaying your activity in a visually appealing format, with options to customize the appearance and sign.
---


Version updated for **https://github.com/seuthootDev/github-readme-zodiac** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/zodiac-dev-card-gist) to find the latest changes.

## Action Summary

This GitHub Action generates a personalized zodiac-themed profile card for your GitHub README based on your username and birthdate. It automates the process of displaying your activity in a visually appealing format, with options to customize the appearance and sign.

## What's Changed

## What's new

### 💞 Compatibility card: `/api/compat`

Put two developers on one card and see how their signs get along.

`/api/compat?user1=USER&user2=OTHER`

<img src="https://github-readme-zodiac.vercel.app/api/compat?user1=seuthootDev&user2=octocat" width="480" alt="Compatibility card">

- The score comes from the **aspect** between the two signs (conjunction, sextile, square, trine, opposition, …) plus their **elements** (fire, earth, air, water), with a dev-flavoured one-liner for each aspect.
- Options: `sign1` / `sign2`, `birthdate1` / `birthdate2`, `name1` / `name2`, `width` (default `480`). Without a sign or birthdate, each user gets the same sign as on their own card.
- Each user is looked up with a single GitHub call.

See [Compatibility card](https://github.com/seuthootDev/github-readme-zodiac#compatibility-card) in the README.

### Improvements and fixes
- `username=` also accepts `@name` and GitHub profile URLs (#3)
- An invalid `sign=` or impossible `birthdate=` (e.g. `1995-02-31`) now shows a clear error instead of being silently ignored (#5)
- `sign=` cards say the sign was chosen instead of "mapped by star-seed" (#2)
- Error cards and `/api/profile` show a short message instead of raw GitHub API JSON (#7, #9)
- CI runs the tests on Node 18–24; issue and PR templates

The pinned-Gist Action is unchanged; `@v1` now points to this release.

**Full Changelog**: https://github.com/seuthootDev/github-readme-zodiac/compare/v1.0.0...v1.1.0

