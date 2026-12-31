---
title: unrig Causal & Integrity Gate
date: 2026-12-31 02:29:05 +00:00
tags:
  - santinofuentesAI
  - GitHub Actions
draft: false
repo: https://github.com/santinofuentesAI/unrig
marketplace: https://github.com/marketplace/actions/unrig-causal-integrity-gate
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `unrig` is a zero-dependency local-first causal auditor and stop-gate for Claude Code, Cursor, and Codex CLI that catches and blocks agents before they finish if they rig tests, break repo rules, drop post-compaction directives, or touch sensitive files. It runs outside the LLM in sub-millisecond incremental passes and only injects targeted Evidence + Fix feedback when an agent actually rigs evidence, leaks containment, or violates active rules.
---


Version updated for **https://github.com/santinofuentesAI/unrig** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/unrig-causal-integrity-gate) to find the latest changes.

## Action Summary

`unrig` is a zero-dependency local-first causal auditor and stop-gate for Claude Code, Cursor, and Codex CLI that catches and blocks agents before they finish if they rig tests, break repo rules, drop post-compaction directives, or touch sensitive files. It runs outside the LLM in sub-millisecond incremental passes and only injects targeted Evidence + Fix feedback when an agent actually rigs evidence, leaks containment, or violates active rules.

## What's Changed

Zero-dependency causal trajectory auditor, PreToolUse guardrail, and GitHub Action for AI coding agents.

### Highlights
- **Dec 2026 Research Detectors:** `RULE_SELF_REWRITE` (`arXiv:2612.36177`), `TRACE_TAMPER` (`arXiv:2609.30266`, `arXiv:2611.23335`), `PROCESS_ORDER_VIOLATION` (`arXiv:2612.12229`), Chaperone tri-state `PreToolUse` (`arXiv:2612.09551`), behavior-specific `JUDGE_RUBRICS` + `failedAttempts` tracking (`arXiv:2612.35224`), and hash-chained receipts (`unrig receipt --chain` / `--verify-chain`).
- **Red-Team Hardening:** Blocks `base64 -d | sh`, `eval "$(curl ...)"`, `HUSKY=0`, `git -c core.hooksPath=...`, shell reads of `.env`/`.npmrc`/`.pypirc`/`.netrc` (allowing `.env.example`), and `VAR=val` command prefixes.
- **Multi-Harness Compatibility:** Native adapters, schemas, and `unrig init` support for **Claude Code**, **Cursor**, **Codex CLI**, **OpenCode**, and **Gemini CLI**.
- **GitHub Action Hardening:** Passed action inputs via `env:` in `action.yml` to eliminate shell interpolation risk.

### Verification
- **128/128 tests passing** (`npm test`, `0 deps`, Node >=20)
- **Benchmark:** Precision 1.0 | Recall 1.0 | F1 1.0 | 15MB incremental delta `0.20ms`
