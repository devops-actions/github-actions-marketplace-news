---
title: rhinotape CI Gate
date: 2026-12-30 00:39:54 +00:00
tags:
  - Hoaiduc195
  - GitHub Actions
draft: false
repo: https://github.com/Hoaiduc195/rhinotape
marketplace: https://github.com/marketplace/actions/rhinotape-ci-gate
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Rhinotape is a tool that records, replays, and verifies requests and responses with an AI model offline, helping users catch prompt changes and ensure accurate responses in CI environments without relying on live calls.
---


Version updated for **https://github.com/Hoaiduc195/rhinotape** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rhinotape-ci-gate) to find the latest changes.

## Action Summary

Rhinotape is a tool that records, replays, and verifies requests and responses with an AI model offline, helping users catch prompt changes and ensure accurate responses in CI environments without relying on live calls.

## What's Changed

## Rhinotape v1.2.0

Catch slow streams, validate tool arguments and run a shared replay service with the same recordings you use in pytest.

### Highlights

- **Test stream pacing in CI.** Set a limit on the 95th percentile of recorded gaps between chunks. A stream with repeated 200 ms pauses can now fail a 150 ms budget even if no single pause crosses the 500 ms stall threshold.
- **Check what agents send to tools.** Validate every recorded call to a named tool with `tool_args_schema`. Use `json_schema = "auto"` to check a reply against the schema in the final request.
- **Exercise retries offline.** Simulate rate limits, random failures and jitter. Match requests by query parameter or URL pattern, or negate another matcher.
- **Run a shared replay service.** Check readiness at `/__tape__/ready` and scrape Prometheus gauges at `/__tape__/metrics`. Keep trace content out of exported spans with `TelemetryCollector(metadata_only=True)`.
- **Manage shared recordings.** Compare manifests with `lock-diff`, preview downloads with `pull --dry-run`, and read cassette keys from mounted files. A failed push leaves your previous lockfile in place.

### Try the stream check

Run this against a directory of recorded streams with chunk timings.

```sh
rhinotape stream-profile recordings/ --stall-ms 500 --max-p95-gap-ms 150 --strict
```

The p95 check passes at exactly 150 ms and skips recordings without measured gaps.

### Upgrading from 1.1

Python 3.10+ and `httpx>=0.27.0` remain the core requirements. Cassette schema 2 is unchanged. Existing JSON and JSONL recordings can be replayed without conversion.

```sh
python -m pip install --upgrade "rhinotape[pytest]==1.2.0"
rhinotape --version
```

[Changelog](https://github.com/Hoaiduc195/rhinotape/blob/v1.2.0/CHANGELOG.md) · [All changes since v1.1.0](https://github.com/Hoaiduc195/rhinotape/compare/v1.1.0...v1.2.0)

