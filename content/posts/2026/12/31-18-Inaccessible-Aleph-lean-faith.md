---
title: lean-faith Semantic Audit
date: 2026-12-31 18:36:17 +00:00
tags:
  - Inaccessible-Aleph
  - GitHub Actions
draft: false
repo: https://github.com/Inaccessible-Aleph/lean-faith
marketplace: https://github.com/marketplace/actions/lean-faith-semantic-audit
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The action audits Lean 4 theorem statements for various potential errors such as vacuous truths, provably false `sorry` stubs, totalisation traps, and shadowed local definitions. It automates the identification of these issues before or after proof search to ensure kernel soundness and axiom purity in formal mathematics specifications.
---


Version updated for **https://github.com/Inaccessible-Aleph/lean-faith** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lean-faith-semantic-audit) to find the latest changes.

## Action Summary

The action audits Lean 4 theorem statements for various potential errors such as vacuous truths, provably false `sorry` stubs, totalisation traps, and shadowed local definitions. It automates the identification of these issues before or after proof search to ensure kernel soundness and axiom purity in formal mathematics specifications.

## What's Changed

Version `1.2.0` introduces Audit Protocol `2.0` and keeps the default v1 output compatible. See the [migration guide](docs/audit-v2-migration.md) for CLI and MCP changes, verification results, and comparisons with the `bf8f641` baseline.

### Added & Changed
- Kernel probes now elaborate dependent types before removing hypotheses, preserve proof names introduced by macros, and restore omitted proof terms after checking type equivalence. This fixes seven incomplete probes in Batteries and Mathlib.
- Blind translation and judging now receive Lean's defining equations for recursive functions and the local definitions those equations use. Changes to the equations invalidate model cache entries and trigger a new comparison in diff audits.
- Windows MCP diff audits now run Git with a separate standard input so an open client connection cannot block repository discovery.
- Added the `opencode-go` provider with subscription key lookup, client identification, and stable session headers for translation, judging, and retries.
- **Unified Audit Protocol `2.0` & Single Decision Point (`audit_result.py`, `audit_policy.py`, `report_compat.py`)**: Added canonical `AuditReportV2` with `TargetResolution`, `TargetRef`, `CheckRun`, `Evidence`, `ProofReceipt`, `FindingV2`, `Policy`, and `Decision`. CLI, Markdown, SARIF, HTML, Blueprint, MCP, coverage, and benchmarks consume the same decision. Default output remains compatible `v1`; explicit `--format v2` selects Protocol `2.0`.
- **Target-Bound Negation Verification (`LSG301`) & Strict Diff Classification (`LSG207`)**: Refutations must prove `¬P` against the exact target declaration/member with foundational-only axioms (`propext`, `Classical.choice`, `Quot.sound`) and live replay. Unrelated examples, `sorryAx`, cycles, and stale snapshots are rejected. Diff equivalence separates `forward` (`Head → Base`), `backward` (`Base → Head`), and independent `separation` (`¬(Head ↔ Base)`); structural risk never fabricates `separated_proved`.
- **Cache Replay & Retention Hardening (`cache.py`, `llm_auditor.py`, `joint_roots.py`)**: Default retention is `digest_only` (no raw model prompts/outputs persisted). Explicit `replay_allowed` replays validated model artifacts with zero new model calls/tokens while re-running proof verification live on every hit. Stage response validation enforces strict majority voting, shared retry budget, and abstention (`UNDECIDABLE` / `LSG304`) vs invalid-response errors.
- **Unified Target Resolution, Git Diff Scope & Scoped `autoImplicit` (`target_resolution.py`, `git_diff.py`, `Extract.lean`)**: Exact qualified-name matching across files, directories, joint roots, spec resolver, dep slicer, external gates, coverage, and benchmarks. Git diff uses `merge-base`, NUL-delimited `--name-status -z`, snapshot verification, and config-only `LSG017` checks. `LSG016` tracks command-local `set_option autoImplicit` scope.
- **Reproducible Benchmarks & Resume (`bench_manifest.py`, `bench_checkpoint.py`, `bench_metrics.py`)**: External benchmark `auto` defaults offline to `kernel`; pass `--llm` explicitly to enable model calls. Frozen manifests, content-bound checkpoint keys, atomic append-only attempt logs, explicit retry isolation, five mutually exclusive canonical states (`error`, `fallback`, `incomplete`, `abstain`, `scored`), and paired project-bootstrap comparisons.
- **CI, Release Verification & Historical Reconciliation (`.github/workflows/ci.yml`, `.github/workflows/release.yml`, `README.md`, `docs/audit-v2-migration.md`)**: Preserved Ubuntu/Windows CI matrix, added pinned `leanprover/lean4:v4.38.0-rc2` compatibility job with offline stubs, upgraded `verify-wheel` to test bundled `Extract.lean`, 6 MCP tools, 26 seed cases, CLI exit codes (`0`/`1`/`2`), and SARIF 2.1.0 from an empty isolated directory, and withdrew unbacked round-2 `cslib` comparative claims pending paired reproducible artifacts.

