---
title: HAR Kit (Validate & Redact HAR 1.2)
date: 2026-12-31 17:56:26 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/har-kit
marketplace: https://github.com/marketplace/actions/har-kit-validate-redact-har-1-2
version: v0.1.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action `har-kit` is a zero-dependency tool designed to validate, sanitize, and analyze HAR 1.2 files for sensitive information such as credentials and personal data, with features like pseudonymization and OPSEC hygiene. It supports various runtimes including Node.js, Bun, Deno, and Web Standards environments. The action provides functions to validate HAR structures, sanitize sensitive values, and detect leaks before uploading CI artifacts.
---


Version updated for **https://github.com/vovanmix-oss/har-kit** to version **v0.1.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/har-kit-validate-redact-har-1-2) to find the latest changes.

## Action Summary

The GitHub Action `har-kit` is a zero-dependency tool designed to validate, sanitize, and analyze HAR 1.2 files for sensitive information such as credentials and personal data, with features like pseudonymization and OPSEC hygiene. It supports various runtimes including Node.js, Bun, Deno, and Web Standards environments. The action provides functions to validate HAR structures, sanitize sensitive values, and detect leaks before uploading CI artifacts.

## What's Changed

### Security & Performance Fixes
- Scrub HTTP/2 and HTTP/3 `:path` request pseudo-headers via `scrubRequestUrl` so query and fragment tokens never leak in browser/Playwright captures.
- Replace Node `Buffer.from` in `isLikelyBasicAuthToken` with Web-standard `atob` + `TextDecoder` so browsers, Cloudflare Workers, Deno, and Bun redact inline `Basic` credentials reliably.
- Anchor `PERCENT_SPAN_RE` to token boundaries and short-circuit unterminated PEM blocks, eliminating (N^2)$ backtracking on large traces (< 50 ms on 190 KB hostile payloads).
- Add unprefixed `anthropic-api-key` / `openai-api-key` headers, legacy 48-char `sk-...` keys, and `127.0.0.0/8` loopback OPSEC scrubbing.
