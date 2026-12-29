---
title: Event Schema Breaking-Change Gate
date: 2026-12-29 17:28:42 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/event-schema-breaking-gate
marketplace: https://github.com/marketplace/actions/event-schema-breaking-change-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Event Schema Breaking-Change Gate GitHub Action checks for breaking changes and wire-compatibility regressions in Kafka, Avro (`.avsc`), Protocol Buffers (`.proto`), AsyncAPI 2.x/3.x (`.yaml`/`.yml`/`.json`), and JSON Event Schema. It uses zero runtime dependencies and deterministically outputs SARIF reports, CSVs, and JSON integrity envelopes with SHA-256 digests. The action supports compatibility modes for backward, forward, and full checks and can be run in PR or directory diff modes.
---


Version updated for **https://github.com/datadock-labs/event-schema-breaking-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/event-schema-breaking-change-gate) to find the latest changes.

## Action Summary

The Event Schema Breaking-Change Gate GitHub Action checks for breaking changes and wire-compatibility regressions in Kafka, Avro (`.avsc`), Protocol Buffers (`.proto`), AsyncAPI 2.x/3.x (`.yaml`/`.yml`/`.json`), and JSON Event Schema. It uses zero runtime dependencies and deterministically outputs SARIF reports, CSVs, and JSON integrity envelopes with SHA-256 digests. The action supports compatibility modes for backward, forward, and full checks and can be run in PR or directory diff modes.

## What's Changed

Offline Kafka, Avro, Protobuf, AsyncAPI & JSON Event Schema wire-compatibility and breaking-change gate (14 rules EVT-001..EVT-014). Zero deps, zero egress, node24, SARIF 2.1.0 + RFC 4180 CSV + SHA-256 JSON. 63/63 tests PASS.
