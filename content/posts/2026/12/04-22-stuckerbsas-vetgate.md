---
title: vetgate security gate for AI-written code
date: 2026-12-04 22:40:56 +00:00
tags:
  - stuckerbsas
  - GitHub Actions
draft: false
repo: https://github.com/stuckerbsas/vetgate
marketplace: https://github.com/marketplace/actions/vetgate-security-gate-for-ai-written-code
version: v0.11.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  A fast, local security and quality gate for code written or changed by LLM coding agents, focusing on security, SQL and DB migration issues, config/env/container checks, billing patterns, quality practices, performance optimization, dependency checks, deterministic findings, low noise operation, and built for agents.
---


Version updated for **https://github.com/stuckerbsas/vetgate** to version **v0.11.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vetgate-security-gate-for-ai-written-code) to find the latest changes.

## Action Summary

A fast, local security and quality gate for code written or changed by LLM coding agents, focusing on security, SQL and DB migration issues, config/env/container checks, billing patterns, quality practices, performance optimization, dependency checks, deterministic findings, low noise operation, and built for agents.

## What's Changed

Measured against CodeQL: JS 54% -> 58% recall at 92% precision, C# 67% -> 72% recall at 86% precision. Calibration over real repositories: 686 -> 686, no rule went up.
- C# `SQL_INJ` false alarms fixed: top-level statements are now a taint scope, tuple deconstruction (`var (a, b) = cond ? (..) : (..)`) carries each element's own taint, and SQL built in a helper is judged by what the visible same-file call passes. A migration runner or interpolated literals are `low`, not `high`; request data through the same shapes stays `high`.
- C# `EXCEPTION_DETAILS_IN_RESPONSE`: `Response.Write(ex...)` and WebForms control text (`System.Web` files only).
- C# `INSECURE_RANDOM`: same-file helper that builds a secret-named value with `System.Random`.
- Node.js `XSS_RAW_HTML`: `new Response(x)` as HTML, JSDOM `runScripts: "dangerously"`, `dangerouslySetInnerHTML` in a props object, `createContextualFragment`, `$sce.trustAs*`, jQuery `.html()` / `.append()` / `$("<..." + x)` with tainted data, pasted / dropped HTML (`getData('text/html')`); `res.send("..." + x)` at low.


