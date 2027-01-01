---
title: E2E Self-Heal
date: 2027-01-01 18:21:16 +00:00
tags:
  - Lee-Dongwook
  - GitHub Actions
draft: false
repo: https://github.com/Lee-Dongwook/E2E-Self-Heal
marketplace: https://github.com/marketplace/actions/e2e-self-heal
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The AI-Driven E2E Test Self-Healing Engine automatically repairs broken Playwright E2E tests with an AI agent built on LangGraph. It diagnoses failures, patches broken selectors and waits, verifies the new selector against the live DOM, re-runs tests until they pass or a retry cap is hit, and writes fixes back as local CLI or CI GitHub Action PRs. The engine offers two modes: auto-healing and review, with the latter providing source-level suggestions for fixing broken selectors.
---


Version updated for **https://github.com/Lee-Dongwook/E2E-Self-Heal** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/e2e-self-heal) to find the latest changes.

## Action Summary

The AI-Driven E2E Test Self-Healing Engine automatically repairs broken Playwright E2E tests with an AI agent built on LangGraph. It diagnoses failures, patches broken selectors and waits, verifies the new selector against the live DOM, re-runs tests until they pass or a retry cap is hit, and writes fixes back as local CLI or CI GitHub Action PRs. The engine offers two modes: auto-healing and review, with the latter providing source-level suggestions for fixing broken selectors.

## What's Changed

## Highlights
- **A working default model.** The default NVIDIA model is now `nvidia/nemotron-3.5-super-vl-120b-a12b` (#536). 0.7.0's default, `minimaxai/minimax-m3.1-flash`, stopped answering reliably on the free tier (timeouts and `429`s). On the full safety benchmark Nemotron 3.5 Super scored every scenario as labeled with every gate passing, though about 5 times slower than Gemini 3.5 Flash-Lite.
- **Each repair loop plans with the evidence of the run that just failed** (#511). The page snapshot and the ambiguous-target check used to come from the first failure only; now every failed run hands the next loop its own snapshot, and an ambiguity revealed by a later step ends the run with `ambiguous_target` instead of reaching the model. The snapshot is the `Error Context` file Playwright attached to the failing test being repaired; without one, a snapshot is used only when the test's file and declaration line match exactly one.
- **Three optional providers:** Nodecode (#520, @ThomShark), Hopscotch (#529, @robpalumbowow) and TrustedRouter (#534, @jperla), each an OpenAI-compatible router with its own `*_API_KEY`, base URL and default model. The maintainers have not run them.
- **`e2e-healer architecture-benchmark`** (#376) compares the repair graph with a one-shot baseline on the same scenarios, model and budgets, under the same guardrails, and records every candidate each system proposed.
- **A copied `.env.example` works with only the key filled in** (#542). Blank generic `E2E_HEALER_LLM_*` values now count as unset, so provider defaults apply.
- **The product API accepts GitHub Actions OIDC uploads** (#353), with GitHub's signing keys cached per process and refetched safely on rotation.
- **A killed parallel safety benchmark no longer leaves project copies behind** (#459).

## Upgrading
- To keep the previous NVIDIA model, set `E2E_HEALER_LLM_MODEL=minimaxai/minimax-m3.1-flash`.
- The legacy `E2E_HEALER_NVIDIA_*` lines in `.env.example` are now commented out; existing `.env` files are unaffected.
- A test reporter that prints no failure header and attaches no `Error Context` file now gets no page snapshot. Playwright's `list`, `line` and `dot` reporters print both.
- Self-hosted product API: set `PRODUCT_API_OIDC_AUDIENCE` to the Action's `upload-url` without a trailing slash, and give `PRODUCT_API_ALLOWED_REPOSITORY_OWNERS` as a JSON array (`["acme","beta"]`).
- Safety-benchmark copies left by earlier versions (`e2e-healer-safety-*` without `-copies-` in the temp directory) aren't recognized by the new cleanup; delete them by hand once.

## Release gates
The release run was local, on the release commit, with CI's settings (`gemini-3.5-flash-lite`, `--apply-patches --jobs 1 --enforce-gates`, exit 0): all 49 scored scenarios as labeled, with `false_green_rate` 0% (n=22), `refusal_accuracy` 100% (n=25), `incorrect_refusal_rate` 0% (n=24) and `error_count` 0. The shipped default model (`nvidia/nemotron-3.5-super-vl-120b-a12b` on NVIDIA) passed `examples-heal` on the release commit.

Full changelog: [CHANGELOG.md](https://github.com/Lee-Dongwook/E2E-Self-Heal/blob/v0.8.0/CHANGELOG.md#080---2026-12-31)


