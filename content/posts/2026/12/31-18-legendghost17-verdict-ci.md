---
title: VERDICT Agent Gate
date: 2026-12-31 18:16:56 +00:00
tags:
  - legendghost17
  - GitHub Actions
draft: false
repo: https://github.com/legendghost17/verdict-ci
marketplace: https://github.com/marketplace/actions/verdict-agent-gate
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  VERDICT is a GitHub Action that automates deterministic CI/PR gates for AI agent tool calls and MCP servers by analyzing recorded traces against predefined policies and golden baselines. It helps catch broken tool schemas, unauthorized tool sequences, secret/PII leaks, budget spikes, and golden baseline drift before merging PRs with zero LLM/GPU calls.
---


Version updated for **https://github.com/legendghost17/verdict-ci** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/verdict-agent-gate) to find the latest changes.

## Action Summary

VERDICT is a GitHub Action that automates deterministic CI/PR gates for AI agent tool calls and MCP servers by analyzing recorded traces against predefined policies and golden baselines. It helps catch broken tool schemas, unauthorized tool sequences, secret/PII leaks, budget spikes, and golden baseline drift before merging PRs with zero LLM/GPU calls.

## What's Changed

- **Golden baseline drift protection**:
  - Added `verdict check --update-baseline <path>` to record golden run metrics (`total_tool_calls`, `total_tokens`, `total_latency_ms`, `tool_sequence_signature`) with deterministic sorted-key JSON output (`json_reporter.py`).
  - Added configurable regression drift thresholds in `verdict.yaml`: `max_token_drift_pct`, `max_latency_drift_pct`, `max_tool_call_drift_pct`, and `fail_on_sequence_drift`.
  - Added a `### Baseline Drift` Markdown table in `artifacts/verdict.md` and `drift_metrics` in `artifacts/verdict.json`.
  - Safely handles zero baseline values (no `ZeroDivisionError`), legacy v0.2.0 baseline files (optional metric fields), missing baselines (`exit code 2`), and schema version mismatches (`exit code 2`).
- **New trace adapters (`verdict ingest`)**:
  - Added `--format anthropic` (Messages API `tool_use` / `tool_result` blocks, `is_error`, out-of-order correlation, and `input_tokens + output_tokens` totals) and `--format otel` (OTLP `resourceSpans` / `scopeSpans` / `spans` and flat spans using `gen_ai.tool.*` and `tool.*` conventions with typed OTLP attribute decoding and nanosecond duration calculation).
  - Updated `auto` detection to recognize Anthropic and OpenTelemetry records alongside MCP, OpenAI, and LangGraph.
- **Growth, community & release automation**:
  - Added `.github/FUNDING.yml`, structured issue templates (`bug_report.yml`, `adapter_request.yml`, `enterprise_setup.yml`), and `.github/workflows/publish.yml` for tag-triggered PyPI OIDC Trusted Publishing and automated GitHub Releases.
  - Added `docs/LAUNCH_KIT.md` with ready-to-paste launch posts and expanded `README.md` with **Why Teams Adopt VERDICT** and **Commercial Support, Custom Policies & Enterprise CI Setup**.


**Full Changelog**: https://github.com/legendghost17/verdict-ci/compare/v0.2.0...v0.3.0
