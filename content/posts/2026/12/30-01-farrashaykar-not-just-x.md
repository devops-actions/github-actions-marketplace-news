---
title: not-just-x check
date: 2026-12-30 01:14:34 +00:00
tags:
  - farrashaykar
  - GitHub Actions
draft: false
repo: https://github.com/farrashaykar/not-just-x
marketplace: https://github.com/marketplace/actions/not-just-x-check
version: v0.23.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  not-just-x is an anti-slop and humanizer skill that automatically improves text quality across multiple languages, including English, Indonesian, and Mandarin Chinese. It helps writers avoid AI slop by identifying and correcting common machine-generated habits, ensuring that the output reads naturally like a person wrote it. The tool uses plain Markdown references and small Node scripts to provide rules, checks, and rewrite guidance, making it easy to integrate into any project.
---


Version updated for **https://github.com/farrashaykar/not-just-x** to version **v0.23.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/not-just-x-check) to find the latest changes.

## Action Summary

not-just-x is an anti-slop and humanizer skill that automatically improves text quality across multiple languages, including English, Indonesian, and Mandarin Chinese. It helps writers avoid AI slop by identifying and correcting common machine-generated habits, ensuring that the output reads naturally like a person wrote it. The tool uses plain Markdown references and small Node scripts to provide rules, checks, and rewrite guidance, making it easy to integrate into any project.

## What's Changed

## not-just-x 0.23.0

- Hard fact gate: `check.mjs original.md edited.md --fail-on-facts` exits with code 3 when a `changed` fact is outside `--allow-facts` (case-insensitive substrings matched against kind, message, old and new values). Use `failOnFacts` and `allowFacts` in `.notjustx.json`; JSON includes `factsGate` when enabled. Level `check` warnings still report without failing the gate.
- Fact-guard coverage: Mandarin degree bounds (`最高`, plus `最多`/`至多`, and English `up to`/`at most`/`maximum`/`highest`) are tracked when the number stays; Chinese month-day and year-month-day dates and Chinese negation/certainty markers are now covered. Tests cover `最高能省 30%` → `能省 30%`, date shifts and dropped negation.
- `zh-stock-metaphor` now catches `质的飞跃`; `chinese.md` adds minimal-change guidance for casual particles and slang, `最高`/`至多` bound checks and a fact-guard fidelity note.
- Short-text warning uses characters for Mandarin and words otherwise; documented in `docs/FAQ.md` and `docs/RULES.md`.
- Script-only demo with no model, API key or network in `examples/script-only-demo.md` and `examples/script-only/`.
- README limits and FAQ updated in all six languages: fidelity not truth, hard fact gate, short-text warning and script-only demo.
- Detector results deduplicated: desklib appears once with its 96-text run; the superseded 84-text row is removed from READMEs, `docs/BENCHMARKS.md` and the detector summary.
- Tests: 257 pass; lint, links, visuals and metadata checks pass.
