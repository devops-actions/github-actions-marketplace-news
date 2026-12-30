---
title: not-just-x check
date: 2026-12-30 11:28:16 +00:00
tags:
  - farrashaykar
  - GitHub Actions
draft: false
repo: https://github.com/farrashaykar/not-just-x
marketplace: https://github.com/marketplace/actions/not-just-x-check
version: v0.27.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  not-just-x is an anti-slop and humanizer skill designed to improve the readability of text by identifying machine-generated patterns and rewriting them in a more natural way. It supports multiple languages including English, Indonesian, and Mandarin Chinese, making it suitable for various types of content such as prose, captions, product pages, career documents, papers, code comments, UI strings, documentation, prompts, and data narratives. The skill is entirely self-contained with zero dependencies and can be used via CLI, MCP server, or GitHub Action interfaces.
---


Version updated for **https://github.com/farrashaykar/not-just-x** to version **v0.27.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/not-just-x-check) to find the latest changes.

## Action Summary

not-just-x is an anti-slop and humanizer skill designed to improve the readability of text by identifying machine-generated patterns and rewriting them in a more natural way. It supports multiple languages including English, Indonesian, and Mandarin Chinese, making it suitable for various types of content such as prose, captions, product pages, career documents, papers, code comments, UI strings, documentation, prompts, and data narratives. The skill is entirely self-contained with zero dependencies and can be used via CLI, MCP server, or GitHub Action interfaces.

## What's Changed

## not-just-x 0.27.0

- Offline static playground in `playground/`: open `index.html` in a browser and check a draft plus an optional edited version. It shows findings, rule hits, fact diff and the short-text score warning across modes and languages, with English, Indonesian and Mandarin examples, no install and no network.
- `tools/build-playground.mjs` generates `playground/engine.js` from the same rules, `slop.mjs`, `facts.mjs`, `voice.mjs`, `config.mjs`, `redact.mjs` and weights the CLI uses (`npm run playground:build`, `npm run playground:check`). `tests/playground.test.mjs` fails on stale output and checks inspect, score, rule hits and fact diffs against the CLI for English, Indonesian, Mandarin, code mode and rule selections.
- Held-out vanguard detector rerun on the 30 December 2026 held-out comparison (96 English texts, 12 pairs per arm) on an NVIDIA RTX 3090 (24 GB): for not-just-x the share above threshold fell from 100.0% to 41.7% (7 down, 0 up; exact McNemar p=0.016; median change -18.56, 95% interval -20.49 to -11.85). The plain prompt went from 100.0% to 63.6% (11 pairs), and other skill arms ended between 50.0% and 66.7%, so not-just-x ended lowest on vanguard.
- Greyscope still reports the earlier 84-text comparison (91.7% to 83.3%) because its 8.4 GB model download did not finish; the READMEs, `docs/BENCHMARKS.md` and `evals/detectors/README.md` state this.
- Test compute specifications now appear in all six READMEs without naming compute providers: CPU-only reruns on 2 cores (Intel Core i3-7020U, 8 GB RAM), NVIDIA T4 16 GB for the 27 December calibration, and NVIDIA RTX 3090 24 GB on a 96-vCPU, 110 GB RAM host for the 30 December vanguard rerun.
- Updated `docs/ARCHITECTURE.md`, `docs/FAQ.md`, `docs/ROADMAP.md`, `docs/AUDIT.md`, `docs/BACKLOG-AUDIT.md`, `docs/BENCHMARKS.md`, `evals/detectors/README.md`, `evals/detectors/score.py` and the six READMEs.
- Tests: 276 pass; lint, links, visuals, metadata, data checksum and playground freshness checks pass; CI green on Linux Node 20/22/26 and Windows Node 24.
