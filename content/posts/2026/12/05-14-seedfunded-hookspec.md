---
title: hookspec Webhook Chaos Test
date: 2026-12-05 14:26:37 +00:00
tags:
  - seedfunded
  - GitHub Actions
draft: false
repo: https://github.com/seedfunded/hookspec
marketplace: https://github.com/marketplace/actions/hookspec-webhook-chaos-test
version: v1.5.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action provides a zero-dependency tool to locally sign and verify webhooks from various providers, including Stripe, GitHub, Slack, and more. It supports replaying recorded live webhooks with provider-accurate cryptographic signatures and simulating chaos scenarios in CI environments without the need for external services or accounts.
---


Version updated for **https://github.com/seedfunded/hookspec** to version **v1.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hookspec-webhook-chaos-test) to find the latest changes.

## Action Summary

This GitHub Action provides a zero-dependency tool to locally sign and verify webhooks from various providers, including Stripe, GitHub, Slack, and more. It supports replaying recorded live webhooks with provider-accurate cryptographic signatures and simulating chaos scenarios in CI environments without the need for external services or accounts.

## What's Changed

# Changelog

All notable changes to `hookspec` will be documented in this file.

## [1.5.0] - 2026-12-05

### Added
- **Extensible provider registry:** Added `registerProvider()`, `unregisterProvider()`, `createRegistry()`, and declarative `defineHmacProvider()` factory so teams can plug custom HMAC/webhook providers into `signWebhook`, `verifyWebhook`, `detectProvider`, `createWebhookFixture`, and `runChaosSuite` in ~15 lines.
- **In-process chaos testing (`testWebhookHandler()`):** Run the full 10-scenario chaos & security suite directly against any Web Standard `(request: Request) => Promise<Response>` handler with zero TCP ports, zero flakes, and sub-20ms speed.
- **Node.js drop-in handler (`createNodeWebhookHandler()`):** Zero-dependency `(req, res)` handler for `node:http`, Express, Fastify, and Koa with bounded raw-body reading, `405`/`413`/`400` guards, two-phase idempotency, and event routing.
- **Declarative event routing (`on`):** `createWebhookHandler` and `createNodeWebhookHandler` now support `on: { 'payment_intent.succeeded': ..., '*': ... }` routing with automatic `extractEventName()`.
- **Shared `validateTimestamp()` utility:** Unified replay-window validation across all timestamped providers with automatic millisecond-vs-second mismatch hints.

### Security
- **Direct adapter fail-closed enforcement:** All 13 built-in providers now enforce fail-closed empty-secret checks (`INVALID_KEY`) directly inside `provider.verify()`, even when imported and called outside `verifyWebhook()`.
- **Duplicate timestamp header rejection:** `stripeProvider` and `paddleProvider` now reject headers containing duplicate `t=` / `ts=` timestamp entries (`INVALID_TIMESTAMP`).
- **OWASP redirect hardening:** `runChaosSuite` and `startRecorder` (`--forward`) now enforce `redirect: 'manual'` so 3xx redirects are caught in CI and cannot cause SSRF redirect bounces.

### Changed
- Refactored `github`, `shopify`, `lemonsqueezy`, and `vercel` providers onto `defineHmacProvider()`, removing ~220 lines of duplicated HMAC boilerplate.

## [1.4.0] - 2026-12-05

### Added
- Two-phase lease-then-commit idempotency (`leaseSeconds` → `commit(key, ttlSeconds)`), lossless `bodyBase64` raw-byte recording/replay, `HOOKSPEC_SECRET` env var fallback, `--data -` stdin piping, and `hookspec test --filter`.

### Fixed
- Propagated `signed.url` (Twilio JSON `?bodySHA256=...`) across chaos runner and CLI; cross-OS Windows/Node 22/24 test runner (`scripts/run-tests.mjs`) and 3-OS CI matrix.

## [1.3.0] - 2026-12-02

### Security
- Fail-closed request adapters, streaming `maxBodyBytes` (`413`) + `405` DoS guards, Discord non-numeric timestamp rejection, Twilio JSON `bodySHA256` enforcement, Recorder redaction/forwarding/shutdown fixes, bounded `MemoryIdempotencyStore`, `readRawBody()`, and `hookspec doctor`.

## [1.2.0] - 2026-12-01

### Added
- Dedicated Standard Webhooks adapter (`standard` / `openai` / `supabase` / `polar`), `createWebhookHandler()`, declarative `hookspec.config.json` CI runner (`hookspec init` & `hookspec test`), and `raw-body-whitespace` chaos scenario.

## [1.1.0] - 2026-11-30

### Added
- 4 new providers (Paddle Billing, Lemon Squeezy, Vercel, GitLab), `detectProvider(headers)` / `verify auto`, `createIdempotencyGuard`, `concurrent-duplicate` race chaos, and `--max-latency` SLA gate.

## [1.0.0] - 2026-11-29

### Added
- Initial zero-dependency Web Crypto webhook signer, verifier, chaos simulator, local recorder/replay proxy, CLI, and reusable GitHub Action.

