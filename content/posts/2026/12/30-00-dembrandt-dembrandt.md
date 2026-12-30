---
title: Dembrandt Drift Gate
date: 2026-12-30 00:38:52 +00:00
tags:
  - dembrandt
  - GitHub Actions
draft: false
repo: https://github.com/dembrandt/dembrandt
marketplace: https://github.com/marketplace/actions/dembrandt-drift-gate
version: v0.50.0
dependentsNumber: "5"
actionType: Composite
actionSummary: |
  Dembrandt is a tool that extracts design systems from websites and automates enforcement in CI. It supports exporting design tokens (DTCG) and provides detailed analysis of typography, spacing, borders, shadows, motion, components, and more. The action requires Node.js 20.10+ and can be used through npm or integrated into an editor with the MCP server installed.
---


Version updated for **https://github.com/dembrandt/dembrandt** to version **v0.50.0**.

- This action is used across all versions by **5** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dembrandt-drift-gate) to find the latest changes.

## Action Summary

Dembrandt is a tool that extracts design systems from websites and automates enforcement in CI. It supports exporting design tokens (DTCG) and provides detailed analysis of typography, spacing, borders, shadows, motion, components, and more. The action requires Node.js 20.10+ and can be used through npm or integrated into an editor with the MCP server installed.

## What's Changed

The colours, text and parts a page really uses.

![Dembrandt v0.50.0, from website to design system](https://github.com/dembrandt/dembrandt/releases/download/v0.50.0/v0.50.0.png)

### Added
- Buttons, inputs, links and badges show how they look on hover, and where it applies on focus and press, measured on a real element (#367)
- The parts a page is built from: cards, header, side menu and footer (#382), and sections, tabs, accordions and icon buttons (#394). They are in the JSON, DESIGN.md, the terminal and the HTML report
- `--design-md` describes cards, navigation, button states, motion and voice, and keeps the colours, fields, links and badges that were measured. It follows DESIGN.md spec 0.5.0 (#382, #386)
- A page that says it is an error page is marked in `meta.errorPage` and the run warns about it (#391)

### Changed
- The primary is the colour of the main button when the first pick is on no button, not in the logo and not named as the brand. That includes black, white and pale buttons (#387, #395)
- A crawl takes the primary its pages share when the homepage stands alone (#387, #400)
- Exports name body text, headings, spacing, radius, breakpoints and shadows by what the page uses most, not by the first or smallest value (#364, #397)
- A site that answers with a block page we recognise is an error, `PAGE_BLOCKED` with exit 2. It was returned as the site's design (#368)
- The token check suggests a token only when it is a close replacement (#365)
- The MCP server moves to version 2 of the official SDK, and an install brings 22 packages instead of 112. All 23 tools keep their names and parameters (#369)

### Fixed
- Our clicks on banners and menus no longer send a site's forms, and most scripts that put empty or prefilled fields in an address are stopped. A field a script sends in the background can still go out (#374, #388, #392, #402)
- Contrast, voice, links and screenshots are taken before menus are opened (#371, #372)
- Colours inside a site's own web components are found (#389, #398)
- Colours a page only documents, and rows of decorative dots, no longer count as the brand's (#391, #393)
- The DTCG export writes oklab, oklch and space separated rgb as measured. They came out black (#378)
- Line heights, menu links and buttons are read from the words in them (#385, #387)
- Headers on phones, headers of several bars, and plain footers are found (#383, #384, #389)
- A header icon that opens GitHub is no longer the site logo (#376)
- Borders, breakpoints, easings and the site name match the page (#379)
- Hover colours are found on pages that open with a long menu (#363)
- Every robots.txt group that applies to us is read (#374)
- Scores and badges in the HTML report are readable in the light theme (#375)
- Installing on Node 20 no longer warns or fails with engine-strict (#396)

### Security
- A page can no longer stall a run with one very long style value, and the brand guide PDF opens only Google Fonts (#366)

### Upgrading
- **Take your baselines again.** Many values move on sites that did not change, so a `--compare` gate can fail once. Run `--compare <baseline> --approve`, or regenerate the baseline.
- **Node 20.10 or newer is required.** Older versions already crashed at start.
- A pipeline that passed on a block page now fails with exit 2.
- In the token file, `text-body` and the other plain names hold the most used style, so their values can change.
- An MCP call to an unknown tool returns a protocol error instead of a tool result, and the server stops when its client closes the input.
- Schema 1.51.1. Fields were added and none removed. dembrandt.com and stripe.com: drift score 1 against 0.49.0, threshold 10.

