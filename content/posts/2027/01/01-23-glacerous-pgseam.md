---
title: "pgseam"
date: 2027-01-01 23:43:07 +00:00
tags:
  - "glacerous"
  - GitHub Actions
draft: false
repo: "https://github.com/glacerous/pgseam"
marketplace: "https://github.com/marketplace/actions/pgseam"
version: "v0.2.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The `pgseam` GitHub Action is a tool designed to catch PostgreSQL transaction-pooling bugs and AWS RDS Proxy pinning triggers in CI before production. It runs your test suite through a v3 wire-protocol proxy that maintains a bounded pool of authenticated upstream backends, swapping the client onto a different backend on every `ReadyForQuery('I')`. This prevents hidden session-state bugs from failing live in CI with real Postgres errors. The action can be used to run tests against different PostgreSQL proxies (supavisor, pgbouncer, neon, hyperdrive, rds-proxy) and provides options to configure the maximum number of prepared statements per transaction, ignore rules, and generate reports in various formats."
---


Version updated for **https://github.com/glacerous/pgseam** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pgseam) to find the latest changes.

## Action Summary

The `pgseam` GitHub Action is a tool designed to catch PostgreSQL transaction-pooling bugs and AWS RDS Proxy pinning triggers in CI before production. It runs your test suite through a v3 wire-protocol proxy that maintains a bounded pool of authenticated upstream backends, swapping the client onto a different backend on every `ReadyForQuery('I')`. This prevents hidden session-state bugs from failing live in CI with real Postgres errors. The action can be used to run tests against different PostgreSQL proxies (supavisor, pgbouncer, neon, hyperdrive, rds-proxy) and provides options to configure the maximum number of prepared statements per transaction, ignore rules, and generate reports in various formats.

## What's Changed

## Changelog
* 74febf771b9459ad488b47130b7828ec1539f755 ci(release): add goreleaser, release workflow, fast action.yml, and draft docs
* ca42d3491c1f2fde945cb6cd6068d2a4cc3800a4 feat(proxy): add extended-query fifo state machine, copy tracking, and streaming frames
* 1a1dda6f3aad7aee6e3d48525312e9fe8fdd88ff feat(proxy): add fail-loud sslrequest diagnostics, tls mitm, and proxy benchmarks
* 274e80169d889a16b1d0136c58c0adba0f9cd805 feat(proxy): add stdlib upstream auth and chaos transaction-boundary backend pooler
* d70448ea28edff193c77127d58781018f3cf936f feat(report,cli): add ignore-rule, baseline files, sarif, and github step summary
* def28643b9e298cbab5da2c3a5a67e290f6b805e feat(rules): split parse/execute lifecycle, fix sql rules, and add rds-proxy pin tracker
* 02882546e8d2b1c3c998919a6c05ec8820ce2e14 fix(sqllex): fix quoted identifier infinite loop from shadowed index
* e61425ae342b7529bf5863bdebff5252baf9e334 fix(sqllex,report,proxy): handle escape panic, protocol v3.2, dial errors, and ssl verify-ca
* 61976be4f5534145048d39350cecfc222c09f1d4 test(proxy): guard diagnostic slice in tls reject integration test


