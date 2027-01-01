---
title: EU AI Act Evidence Gate
date: 2027-01-01 17:15:53 +00:00
tags:
  - MohanSha
  - GitHub Actions
draft: false
repo: https://github.com/MohanSha/ai-act-gate-oss
marketplace: https://github.com/marketplace/actions/eu-ai-act-evidence-gate
version: v0.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `ai-act-gate` automates EU AI Act risk drift and Article 50 transparency checks by scanning repositories and pull requests, providing industry rule presets, custom JSON rules packs, and integrating with CycloneDX AI-BOMs and Promptfoo/DeepEval eval reports. It outputs SARIF 2.1.0, updates PR comments, generates Annex IV technical-file drafts, and rolls up executive/DPO readiness dashboards, all while maintaining a tamper-evident SHA-256 hash-chained evidence ledger.
---


Version updated for **https://github.com/MohanSha/ai-act-gate-oss** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-ai-act-evidence-gate) to find the latest changes.

## Action Summary

`ai-act-gate` automates EU AI Act risk drift and Article 50 transparency checks by scanning repositories and pull requests, providing industry rule presets, custom JSON rules packs, and integrating with CycloneDX AI-BOMs and Promptfoo/DeepEval eval reports. It outputs SARIF 2.1.0, updates PR comments, generates Annex IV technical-file drafts, and rolls up executive/DPO readiness dashboards, all while maintaining a tamper-evident SHA-256 hash-chained evidence ledger.

## What's Changed

## What's new in `v0.5.0`

- **Self-contained SVG evidence badge (`ai-act-gate badge`):** Generates accessible shields-style `flat` or `flat-square` SVG badges from `--scan-json`, `--ledger`, or both—zero external fonts, URLs, or scripts, full XML/HTML escaping, and strict engineering-evidence wording (never claims legal compliance or certification).
- **GitHub Action `badge-output` input:** Optional input on `MohanSha/ai-act-gate-oss@v0.5.0` to emit the SVG badge alongside SARIF and Annex IV drafts (plus new `--json-output` flag on `scan`).
- **SARIF `informationUri` update:** Points cleanly to `https://github.com/MohanSha/ai-act-gate-oss`.
- **README polish:** Action snippets pinned to `MohanSha/ai-act-gate-oss@v0.5.0`, badge docs, and links to the Marketplace listing, 20s demo video, live sample scorecard, and printable 1-page CTO/DPO summary.

> *Automated engineering evidence only — not legal advice, certification, or a formal conformity assessment.*

