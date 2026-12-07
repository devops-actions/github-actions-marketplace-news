---
title: Spectra Playwright Report
date: 2026-12-07 06:58:24 +00:00
tags:
  - surkuar
  - GitHub Actions
draft: false
repo: https://github.com/surkuar/spectra-report
marketplace: https://github.com/marketplace/actions/spectra-playwright-report
version: v0.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This action generates detailed failure reports for Playwright tests, providing AI hints for root causes and new vs known failures. It also posts sticky comments on pull requests and shows flaky test detection and quarantine lists. The reports are published as static HTML pages to GitHub Pages or CI artifacts without any infrastructure setup.
---


Version updated for **https://github.com/surkuar/spectra-report** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/spectra-playwright-report) to find the latest changes.

## Action Summary

This action generates detailed failure reports for Playwright tests, providing AI hints for root causes and new vs known failures. It also posts sticky comments on pull requests and shows flaky test detection and quarantine lists. The reports are published as static HTML pages to GitHub Pages or CI artifacts without any infrastructure setup.

## What's Changed

## Spectra Playwright Report v0.2.0

**Upgrade if you publish reports to GitHub Pages.** Until now, reports showed error messages, stack traces, logs and text attachments exactly as your tests produced them. Any token, password or API key in that text was published with the report. GitHub Pages sites are public, **even for private repositories**.

This release also puts Spectra on npm for the first time.

### Security
- **Secrets are masked before the report is written.** Error messages, stacks, code snippets, step titles and errors, stdout/stderr, inline text attachments and annotations are redacted. The masked text is what appears in the report, the PR comment, the job summary and the AI prompt.
- **On by default.** To keep the raw text, use `redact: false` (Action), `--no-redact` (CLI) or `SPECTRA_REDACT=off`.
- **What redaction can't cover:** screenshots, videos, traces, and values typed with `fill()`. If your tests handle real secrets, upload the report as a CI artifact instead of publishing it to Pages. The README shows how.

### Fixes
- **AI hints now run from the Action.** The Action passed empty strings for unset AI inputs, which silently turned AI off. Empty values now count as unset, and an unknown provider produces a warning instead of quietly disabling AI. (#6, #20)
- **No crash when an error message is `__proto__`, `constructor` or a similar name.** Such messages used to crash the summary. (#22)

### New
- **On npm:** `npm i -D spectra-report`
- **Action outputs** `skipped` and `failure-groups`, alongside `total`, `passed`, `failed`, `flaky` and `pass-rate`. Thanks @md1qamar! (#31)

### Behaviour change
Reports and summaries are now redacted by default. If you relied on raw error text in a published report, set `redact: false`.

### Usage
```yaml
- uses: surkuar/spectra-report@v0
  with:
    anthropic-api-key: ${{ secrets.ANTHROPIC_API_KEY }} # optional: AI root-cause hints
```
```
npm i -D spectra-report
```
`v0` always points to the latest v0.x release. To pin this exact version, use `@v0.2.0`.

**Full changelog:** https://github.com/surkuar/spectra-report/compare/v0.1.1...v0.2.0

