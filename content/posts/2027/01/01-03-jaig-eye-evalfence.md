---
title: evalfence
date: 2027-01-01 03:23:06 +00:00
tags:
  - jaig-eye
  - GitHub Actions
draft: false
repo: https://github.com/jaig-eye/evalfence
marketplace: https://github.com/marketplace/actions/evalfence
version: v0.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  **Summary of evalfence GitHub Action:**
  
  evalfence is a regression testing action that automates the comparison of prompt or RAG evaluation results between pull requests and the main branch, providing a confidence interval around changes. It helps avoid false alarms by running several trials per case and ensuring the method's validity through simulation. The tool is designed to be self-contained without requiring SaaS, with support for various LLM endpoints.
---


Version updated for **https://github.com/jaig-eye/evalfence** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/evalfence) to find the latest changes.

## Action Summary

**Summary of evalfence GitHub Action:**

evalfence is a regression testing action that automates the comparison of prompt or RAG evaluation results between pull requests and the main branch, providing a confidence interval around changes. It helps avoid false alarms by running several trials per case and ensuring the method's validity through simulation. The tool is designed to be self-contained without requiring SaaS, with support for various LLM endpoints.

## What's Changed

First release.

### Changed

- **Renamed from errorbar to evalfence** before this release. If you ran it from `main` under the
  old name: the config file is now `evalfence.yaml`, results go to `.evalfence/`, the default
  artifact is `evalfence-results`, and commands see `EVALFENCE=1`. The first run on `main` records a
  new baseline unless you set your own `artifact-name` or use a baseline file. Open pull requests
  get a new comment, and the default `seed` changed, so a borderline verdict can shift.

### Added

- **GitHub Action** that runs eval suites on a pull request, finds the baseline from the base
  branch (the results artifact of the latest successful non-pull-request run), compares, posts
  one updating pull request comment, writes the job summary, and fails the check on a
  regression. Skips cleanly on fork pull requests that have no secrets.
- **Statistical gate**: paired comparison on the same cases, a case-level bootstrap confidence
  interval, a non-inferiority rule against `max_drop`, Holm correction across gated metrics, a
  power readout (minimum detectable drop and cases needed), and an *inconclusive* verdict for
  suites too small or noisy to call.
- **Targets**: `prompt` (template plus provider) and `command` (your own pipeline over JSON
  lines, kept running between cases).
- **Providers**: Anthropic, any OpenAI-compatible endpoint, and a seeded `mock` provider.
  Retries with backoff and `Retry-After`, timeouts, and a `max_calls` cap.
- **Metrics**: `equals`, `contains`, `not_contains`, `regex`, `json_valid`, `json_schema`,
  `max_length`, `recall_at_k`, `mrr`, and LLM-judge `rubric`, `faithfulness` and
  `answer_relevance`.
- **Import** of scores from other tools as JSON lines, gated the same way.
- **CLI**: `init`, `check`, `run`, `compare`, `import`. `check` finds setup mistakes without calling a
  model, and every suite and the baseline are checked before a run spends anything.
- **Errors that say what to do**: suggestions for typos, the reason behind errored trials, and a note
  when a gated metric disappears.
- Detection of edited, added and removed cases, changed metric definitions, model alias moves,
  flaky cases, and runs broken by errored trials.
- A JSON Schema for the config, calibration simulations for the statistics, and two runnable
  examples (a prompt suite and a Python RAG pipeline).

