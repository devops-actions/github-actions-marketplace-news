---
title: "not-just-x check"
date: 2027-01-02 00:08:21 +00:00
tags:
  - "farrashaykar"
  - GitHub Actions
draft: false
repo: "https://github.com/farrashaykar/not-just-x"
marketplace: "https://github.com/marketplace/actions/not-just-x-check"
version: "v0.40.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "This GitHub Action, not-just-x, is designed to process text and detect various language features such as anti-slop, humanizer, and more. It automates the detection of these linguistic features in text inputs across multiple languages including English, Indonesian, Chinese, Japanese, Korean, French, and others. The action can handle different environments like Claude Code, OpenCode, and any agent, offering a versatile tool for language analysis tasks."
---


Version updated for **https://github.com/farrashaykar/not-just-x** to version **v0.40.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/not-just-x-check) to find the latest changes.

## Action Summary

This GitHub Action, not-just-x, is designed to process text and detect various language features such as anti-slop, humanizer, and more. It automates the detection of these linguistic features in text inputs across multiple languages including English, Indonesian, Chinese, Japanese, Korean, French, and others. The action can handle different environments like Claude Code, OpenCode, and any agent, offering a versatile tool for language analysis tasks.

## What's Changed

## What changed in 0.40.0

### Native Japanese, Korean and French planning tasks (5M)
- 12 native-language planning tasks each under `evals/compare/tasks/{ja,ko,fr}/`: 11 assistant-authored fixtures per language across academic abstract/discussion, career cover letter/CV, casual, code README, content and product, plus one clean public text per language (Aozora Bunko Japanese, Global Voices Korean, French Wikipedia; source, credit and licence in the file).
- Written natively, never translated from the English, Indonesian or Mandarin tasks. Non-clean `writer` values say `assistant-authored fixture (not a native human draft; pending native review)`. No native human review, model run or peer arm is claimed.
- Runner, judge and report support Japanese, Korean and French: native prompt branches in `evals/compare/run.mjs`, language names in `judge.mjs`/`report.mjs`, and `not-just-x`/`plain` arms across six languages. `loadTasks` now loads 72 tasks; tests check counts, facts, clean provenance and detected language.

### OpenCode eval isolation and context read path (5C prerequisite, 5L)
- Fixed the eval isolation leak: each OpenCode edit/judge call now gets a private temporary home with only a copy of the provider config and imported credentials, HOME/USERPROFILE/XDG paths set, parent session/config overrides removed, `opencode --standalone`, and the home removed afterwards. A global skill with the same name can no longer be loaded into an arm. `opencodeIsolationEnv` is unit-tested.
- Trimmed the default read path in `SKILL.md`: an ordinary edit reads the language file, matching medium core and one sub file, and skips `core.md`, `revision.md`, `hardening.md`, `formatting.md`, `cli.md` and scripts unless needed. Section 4/5 checks stay in the skill. `docs/CONTEXT-PROFILE.md` records the refreshed static profile.
- A one-task isolated smoke check confirmed reads came from the temporary skill copy, but it still read about 124k tokens on an easy English task. The half-baseline cost target is not claimed; full isolated measurement remains open.

### Security follow-up (5G)
- ClawHub 1.0.17 audit checked at 09:50 UTC on 1 January 2027 (18 findings, Outcome Review).
- Fixed the new Low finding: removed broad `numbers`, `statistics`, `statistik` and `disclosure` activation from `academic/citations-stats`, added specific research-statistics and disclosure phrases, and gated those tokens in `route.mjs` behind context phrases; route tests cover generic and paper requests. Rows 39-40 in `docs/SECURITY-AUDIT.md`.

### Verification and still open
- 453 tests pass; coverage 93.74% lines / 82.97% branches / 93.42% functions; lint (100 scripts, 24 JSON files, 8,301 data rows, 123 public docs), links, visuals, metadata, checksums and playground parity pass.
- Still open: full isolated model-run token/time measurement against the 0.36.0 English baseline; native review or regeneration of beta task fixtures and recorded plain/peer comparison runs; wider corpora, detector calibration, coverage aims and real native review. Beta labels stay beta.

