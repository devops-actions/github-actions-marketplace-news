---
title: readme-kit
date: 2027-01-01 11:12:31 +00:00
tags:
  - Sagargupta16
  - GitHub Actions
draft: false
repo: https://github.com/Sagargupta16/readme-kit-action
marketplace: https://github.com/marketplace/actions/readme-kit
version: v1.1.4
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  readme-kit is a GitHub Action that automates the creation of animated SVG cards from a `profile.yml` file, directly into your repository. It solves the problem of rendering GitHub README widgets using hosted images and provides consistent design by embedding all content in your own repo, ensuring no third-party dependencies or rate limits impact your profile's functionality.
---


Version updated for **https://github.com/Sagargupta16/readme-kit-action** to version **v1.1.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/readme-kit) to find the latest changes.

## Action Summary

readme-kit is a GitHub Action that automates the creation of animated SVG cards from a `profile.yml` file, directly into your repository. It solves the problem of rendering GitHub README widgets using hosted images and provides consistent design by embedding all content in your own repo, ensuring no third-party dependencies or rate limits impact your profile's functionality.

## What's Changed

### Security

- PyYAML 6.0.3 -> 6.0.5, the version that reads your `profile.yml`. It fixes a denial of
  service: a crafted base-60 number could keep the parser busy (CVE-2026-142207, which
  affects every version up to 6.0.4). It also ships wheels for Python 3.15.
  Two rare ways to write merge keys read differently now. With two `<<` lines in one
  entry, only the last one counts. In `<<: [*a, *b]` where both merge the same third
  anchor, a value that `b` overrides now wins over the shared one. One `<<` per entry
  reads as before.

### Changed

- The example profile and the gallery in `examples/` use generic engagement labels, dates and public counts. Only the cards that show that text changed (panels, stats, tiles, timeline and the snippet).

No input, default or card layout changes: rendering the previous
`profile.example.yml` with 1.1.4 gives byte-identical SVGs to 1.1.3.

