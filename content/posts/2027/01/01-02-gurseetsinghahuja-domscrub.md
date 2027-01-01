---
title: DOMScrub Privacy & Leak Guard
date: 2027-01-01 02:43:27 +00:00
tags:
  - gurseetsinghahuja
  - GitHub Actions
draft: false
repo: https://github.com/gurseetsinghahuja/domscrub
marketplace: https://github.com/marketplace/actions/domscrub-privacy-leak-guard
version: v1.0.4
dependentsNumber: "0"
actionType: Node
nodeVersion: 20
actionSummary: |
  The DOMScrub GitHub Action automates the process of identifying and redacting personally identifiable information (PII) and secrets from web pages. It uses mathematical check-digit validators and `Range.getClientRects()` to identify sensitive coordinates in the Light and Shadow DOM, placing irreversible pixelation or blackout masks over them before export. This helps prevent sensitive data from being captured by OCR tools and other automated systems after a screenshot is taken.
---


Version updated for **https://github.com/gurseetsinghahuja/domscrub** to version **v1.0.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/domscrub-privacy-leak-guard) to find the latest changes.

## Action Summary

The DOMScrub GitHub Action automates the process of identifying and redacting personally identifiable information (PII) and secrets from web pages. It uses mathematical check-digit validators and `Range.getClientRects()` to identify sensitive coordinates in the Light and Shadow DOM, placing irreversible pixelation or blackout masks over them before export. This helps prevent sensitive data from being captured by OCR tools and other automated systems after a screenshot is taken.

## What's Changed

## DOMScrub v1.0.4 Security, Accuracy & Microsoft Edge Add-ons Release

- **HAR Scrubber (`:path` & Residual Duplicate Sweep):** Scrubs HTTP/2 `:path` and proxy URI headers (`location`, `content-location`, `referer`, `x-original-url`, `x-rewrite-url`, `x-forwarded-uri`, `x-original-uri`, `x-invoke-path`, `x-invoke-query`) as structured URLs, followed by a post-scrub residual sweep across the HAR tree so any secret redacted in one field cannot survive duplicated elsewhere.
- **Multiline `.env` Secrets & Google Cloud API Keys (`AIza...`):** Brought `AIza...` Google Cloud and Firebase API key detection into parity across `domscrub`, `smart-canvas-pdf`, the MV3 browser extension, `domscrub.com`, and the GitHub Action. Added multiline `KEY=VALUE` and YAML secret assignment scrubbing (`*SECRET*`, `*TOKEN*`, `*API_KEY*`, `*PASSWORD*`, `*PRIVATE_KEY*`) while preserving plain-text line breaks and numeric or boolean config flags (`MAX_TOKENS=4096`, `TOKEN_TTL=3600`).
- **Japanese MyNumber Context Precision:** Ungrouped 12-digit numbers now require a nearby MyNumber label (`MyNumber`, `My Number`, `マイナンバー`, `個人番号`), while `4-4-4` grouped MyNumbers continue matching directly, preventing 12-digit order references from false-positiving.
- **Safe Error Buffer Reset:** Invalid or truncated `.har` and image inputs immediately clear previous output buffers, reset counters to `0`, and disable download actions across the web tools and extension Studio.
- **Microsoft Edge Add-ons Live:** DOMScrub is now officially live across all three major browser extension stores: [Chrome Web Store](https://chromewebstore.google.com/detail/ilgbdeeccnhphhoecbmahgcfliopmjfa), [Mozilla Firefox Add-ons](https://addons.mozilla.org/en-US/firefox/addon/domscrub/), and [Microsoft Edge Add-ons](https://microsoftedge.microsoft.com/addons/detail/lfaamhomnjclnplipifbnfglhbhlhjcl).

Thanks to **Adam Chmara** (`@adamdotenv`) for reporting the HTTP/2 `:path`, multiline `.env`, `Order Ref` MyNumber context, and error-buffer reset catches.
