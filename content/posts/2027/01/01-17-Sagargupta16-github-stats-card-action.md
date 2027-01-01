---
title: Self-hosted GitHub Stats Card
date: 2027-01-01 17:51:12 +00:00
tags:
  - Sagargupta16
  - GitHub Actions
draft: false
repo: https://github.com/Sagargupta16/github-stats-card-action
marketplace: https://github.com/marketplace/actions/self-hosted-github-stats-card
version: v1.4.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the rendering of an animated GitHub stats card as an SVG file in a user's repository. It solves the problem of having a profile README that is dependent on a hosted widget, which can be unreliable due to API quotas. The action uses GraphQL queries to fetch real-time data and renders it into a static SVG file within the repository. This allows for customization and control over the display of GitHub stats, providing a more reliable and consistent experience across different devices and color schemes.
---


Version updated for **https://github.com/Sagargupta16/github-stats-card-action** to version **v1.4.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/self-hosted-github-stats-card) to find the latest changes.

## Action Summary

This GitHub Action automates the rendering of an animated GitHub stats card as an SVG file in a user's repository. It solves the problem of having a profile README that is dependent on a hosted widget, which can be unreliable due to API quotas. The action uses GraphQL queries to fetch real-time data and renders it into a static SVG file within the repository. This allows for customization and control over the display of GitHub stats, providing a more reliable and consistent experience across different devices and color schemes.

## What's Changed

A flat style and a 320 px phone card, both opt-in. With no new inputs set, every
theme and layout renders byte-identical to 1.3.0 (961 renders compared against
1.3.0 over five data sets, six themes, two layouts, eight accents and two titles).

### Added

- `style` input: `classic` (default, the card as in 1.3.0) or `flat`, the look of the profile README the card comes from. Cards and tiles have one fill and one hairline border, with no gradient or glow; labels are mono at 10.5 px, numerals and language names sans. The current streak sits beside the title, green with a pulsing dot while it is live. Every entrance holds its start value from 0 s and rests on the element's own attributes, so a still frame (a link preview, a viewer without SMIL) shows the whole card where the classic card shows empty tiles and an empty calendar.
- The flat wide card's calendar enters one week at a time: 65 animated elements where the classic card has 371 (svg-forge's count). A column outline steps across the year once every 12 s and the busiest day ripples every 2 s; every loop lasts 2 or 12 s.
- `layout: phone`: a 320 px card with six tiles of the past 12 months, the last 20 weeks of the calendar, total stars and followers on one line, and the top languages, with no label under 11.5 px. It exists only in the flat style, so it is drawn flat whatever `style` says, and `style: flat` with `layout: compact` draws it too.
- `fetch_stats()` returns `repo_stars`, the stars of each counted repository by name, from the same paginated query. The card does not draw it; the profile README's vendored copy had added it locally.
- `examples/gallery/flat.svg`, `flat-phone.svg`, `flat-light.svg` and `flat-light-phone.svg`, rendered from the snapshot like the other examples. All 18 report 0 errors under svg-forge's `validate_svg.py --strict-contrast`.
- CI runs the action a third time with `style: flat` and `layout: phone` and asserts the 320 px flat card.

### Documentation

- README: the `style` input and the `phone` layout, a Flat style section, a `<picture>` embed with the 840 px card in a `(min-width: 1012px)` source and the phone card as the `<img>`, and the flat rows in the Measured table.

