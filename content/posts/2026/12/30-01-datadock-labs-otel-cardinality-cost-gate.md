---
title: OpenTelemetry Cardinality & Structured Logging Gate
date: 2026-12-30 01:34:18 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/otel-cardinality-cost-gate
marketplace: https://github.com/marketplace/actions/opentelemetry-cardinality-structured-logging-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `otel-cardinality-cost-gate@v1` is an offline, zero-dependency Node.js ESM CLI and GitHub Action that helps prevent significant costs and performance issues in observability tools like Datadog, Grafana Cloud, and Prometheus. It includes 14 deterministic rules to detect cardinality explosion, span leaks, and sensitive header logging across various programming languages and configurations. The action outputs SARIF reports, CSV files, JSON envelopes, and Markdown summaries for easy tracking of findings.
---


Version updated for **https://github.com/datadock-labs/otel-cardinality-cost-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/opentelemetry-cardinality-structured-logging-gate) to find the latest changes.

## Action Summary

The GitHub Action `otel-cardinality-cost-gate@v1` is an offline, zero-dependency Node.js ESM CLI and GitHub Action that helps prevent significant costs and performance issues in observability tools like Datadog, Grafana Cloud, and Prometheus. It includes 14 deterministic rules to detect cardinality explosion, span leaks, and sensitive header logging across various programming languages and configurations. The action outputs SARIF reports, CSV files, JSON envelopes, and Markdown summaries for easy tracking of findings.

## What's Changed

Offline OpenTelemetry & Prometheus high-cardinality cost-bomb & structured logging gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-otel-cardinality-cost-gate.html
- Support: https://datadock-labs.github.io/support.html
