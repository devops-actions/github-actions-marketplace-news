---
title: not-just-x check
date: 2026-12-30 10:34:34 +00:00
tags:
  - farrashaykar
  - GitHub Actions
draft: false
repo: https://github.com/farrashaykar/not-just-x
marketplace: https://github.com/marketplace/actions/not-just-x-check
version: v0.26.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  not-just-x is an anti-slop and humanizer skill that transforms text into more readable formats across various mediums, supporting English, Indonesian, and Mandarin Chinese. It helps improve text quality by removing machine-made habits, explaining why they are present, and rewriting them to sound natural. Facts remain unchanged, and it supports a wide range of content types including prose, captions, product pages, career documents, papers, code comments, developer text, UI strings, documentation, prompts, and data narratives. The tool is easy to use with plain Markdown references, small Node scripts, and no external dependencies.
---


Version updated for **https://github.com/farrashaykar/not-just-x** to version **v0.26.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/not-just-x-check) to find the latest changes.

## Action Summary

not-just-x is an anti-slop and humanizer skill that transforms text into more readable formats across various mediums, supporting English, Indonesian, and Mandarin Chinese. It helps improve text quality by removing machine-made habits, explaining why they are present, and rewriting them to sound natural. Facts remain unchanged, and it supports a wide range of content types including prose, captions, product pages, career documents, papers, code comments, developer text, UI strings, documentation, prompts, and data narratives. The tool is easy to use with plain Markdown references, small Node scripts, and no external dependencies.

## What's Changed

## not-just-x 0.26.0

- Fact guard v2 (`facts.mjs`): ranges compare by endpoint and order (`10-20` equals `10 to 20`; a reversal is reported); defined acronyms keep the entity (`World Health Organization (WHO)` to `WHO`); month-less days (`the 12th`, `tanggal 12`, `12 日`/`12号`) stay distinct from numeric months (`bulan 12`, `12 月`); common Han-character names framed by person cues are tracked while surname-led words such as 高兴, 程序 and 周报 are skipped. Limits documented in `docs/FAQ.md` and `SKILL.md`.
- Dataset checksum manifest `data/CHECKSUMS.sha256` with `tools/checksums.mjs` (`npm run data:check`) covering all 16 tracked files under `data/`; `tests/data.test.mjs` verifies hashes and scans every `text` field for contacts beyond the `name@example.com` and `000-0000` placeholders.
- Mandarin depth: `tests/zh.test.mjs` now has 16 focused drafts plus 3 casual drafts naming all 33 Mandarin rules; two new behaviour cases (`casual-tidy-zh`, `casual-cut-cta-zh`) bring the suite to 67 cases (31 English, 31 Indonesian, 5 Chinese beta). Recorded matrices still cover the earlier 61-case version.
- Detector rerun on the 30 December 2026 held-out comparison (96 English texts, 12 pairs per arm): desklib and tropa-mini rescored on CPU. For not-just-x, desklib's share above threshold fell from 50.0% to 8.3% (5 down, 0 up; exact McNemar p=0.063; median change -5.06, 95% interval -6.68 to -1.14) and tropa-mini's from 91.7% to 58.3% (4 down, 0 up; p=0.125; median change -5.16, -8.25 to -2.63). Plain prompt: 54.5% to 18.2% (desklib) and 90.9% to 63.6% (tropa-mini), 11 pairs each. Other skill arms ended lower on tropa-mini (no-ai-slop and stop-slop at 33.3%) and on desklib (no-ai-slop at 0.0%). Greyscope and held-out vanguard still report the earlier 84-text comparison: Vast.ai instances stayed in `loading` and the local machine has no GPU, so the 1.6 GB vanguard model was not fetched and greyscope cannot run on 8 GB of RAM. `evals/results/detectors/dec30-en-scores.jsonl`, `new-dec30-texts.jsonl` and `compare-dec30.jsonl` are added for reproducibility.
- `update.mjs` mocked release download and tar extraction test; line coverage rises from 71.0% to 85.6%.
- JSDoc on every exported function in `skills/not-just-x/scripts/`; `jsconfig.json` keeps `checkJs`.
- Updated six READMEs, `docs/BENCHMARKS.md`, `evals/detectors/README.md`, `docs/ROADMAP.md`, `docs/AUDIT.md`, `docs/BACKLOG-AUDIT.md`, `docs/FAQ.md`, `docs/MODELS.md` and `evals/README.md`.
- Tests: 271 pass; lint, links, visuals, metadata and data checksum checks pass; CI green on Linux Node 20/22/26 and Windows Node 24.
