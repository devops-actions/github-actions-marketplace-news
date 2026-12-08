---
title: Chinese Zodiac Dev Card Gist
date: 2026-12-08 14:39:29 +00:00
tags:
  - seuthootDev
  - GitHub Actions
draft: false
repo: https://github.com/seuthootDev/github-readme-chinese-zodiac
marketplace: https://github.com/marketplace/actions/chinese-zodiac-dev-card-gist
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action generates a profile card that displays the user's zodiac sign based on their birthdate and adds it to their GitHub README. It automatically fetches statistics such as repositories, followers, following, and stars from the user's public GitHub activity. The action supports customization through parameters like animal sign, width, glow effect, and theme.
---


Version updated for **https://github.com/seuthootDev/github-readme-chinese-zodiac** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/chinese-zodiac-dev-card-gist) to find the latest changes.

## Action Summary

This GitHub Action generates a profile card that displays the user's zodiac sign based on their birthdate and adds it to their GitHub README. It automatically fetches statistics such as repositories, followers, following, and stars from the user's public GitHub activity. The action supports customization through parameters like animal sign, width, glow effect, and theme.

## What's Changed

## What's new

### 💞 Compatibility card: `/api/compat`

Put two developers on one card and see how their animals get along.

`/api/compat?user1=USER&user2=OTHER`

<img src="https://github-readme-chinese-zodiac.vercel.app/api/compat?user1=seuthootDev&user2=torvalds&birthdate1=1995-04-24&sign2=tiger" width="480" alt="Compatibility card, cute theme">
<img src="https://github-readme-chinese-zodiac.vercel.app/api/compat?user1=seuthootDev&user2=torvalds&birthdate1=1995-04-24&sign2=tiger&theme=classic" width="480" alt="Compatibility card, classic theme">

- Traditional relations decide the score: 六合 Secret Friends, 三合 Trine Allies, 同肖 Twin Signs, 平和 Neutral, 相害 Hidden Friction and 六冲 Opposites, adjusted by the five elements (相生 / 比和 / 相克).
- Works in both themes (`theme=cute` / `classic`).
- Options: `sign1` / `sign2`, `birthdate1` / `birthdate2`, `width` (default `480`), `theme`, `cache_seconds`.
- Each user is looked up with a single GitHub call.

See [Compatibility card](https://github.com/seuthootDev/github-readme-chinese-zodiac#compatibility-card) in the README.

### Improvements and fixes
- New `cache_seconds` parameter keeps the card cached longer, up to one day (#6)
- `username=` also accepts `@name` and GitHub profile URLs (#1)
- An invalid `sign=` or impossible `birthdate=` now shows a clear error instead of being silently ignored (#4)
- Error cards and `/api/profile` show a short message instead of raw GitHub API JSON (#2, #8)
- CI runs the tests on Node 18–24; issue and PR templates

The pinned-Gist Action is unchanged; `@v1` now points to this release.

**Full Changelog**: https://github.com/seuthootDev/github-readme-chinese-zodiac/compare/v1.0.1...v1.1.0

