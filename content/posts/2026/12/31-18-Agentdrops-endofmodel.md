---
title: endofmodel scan
date: 2026-12-31 18:48:07 +00:00
tags:
  - Agentdrops
  - GitHub Actions
draft: false
repo: https://github.com/Agentdrops/endofmodel
marketplace: https://github.com/marketplace/actions/endofmodel-scan
version: v0.6.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **endofmodel** warns you before LLM models retire and provides warnings on live API calls, catches silent redirects, blocks retired models in CI, and is offline-ready. It integrates with popular SDKs like OpenAI, Anthropic, LiteLLM, LangChain, and OpenRouter.
---


Version updated for **https://github.com/Agentdrops/endofmodel** to version **v0.6.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/endofmodel-scan) to find the latest changes.

## Action Summary

**endofmodel** warns you before LLM models retire and provides warnings on live API calls, catches silent redirects, blocks retired models in CI, and is offline-ready. It integrates with popular SDKs like OpenAI, Anthropic, LiteLLM, LangChain, and OpenRouter.

## What's Changed

## Highlights

A data release: `check`, `scan`, the runtime guard and the GitHub Action work as before. The package now bundles every data update since 0.6.1 (December 10).

### Should you upgrade?
- **Library and runtime guard:** yes, unless you set `ENDOFMODEL_AUTO_UPDATE=1` or call `endofmodel.refresh()`. Otherwise you still have the data bundled with your installed version.
- **CLI, GitHub Action, pre-commit hook:** no need. They already download new data on their next run (at most once a day).

### Data
- **Claude Opus 5.6 and Sonnet 5.6** are known. They were reported as unknown model IDs.
- **Together AI** moved 62 removals from December 18, 2026 to **January 4, 2027**, and scheduled `stable-diffusion-xl-base-1.0` for the same day.
- **Ant Ling:** `ling-3.0-flash`, `ling-3.0-flash-vl` and `ming-image-0.1-design` retire on December 31, 2026.
- **Perplexity:** `perplexity/deepseek-v4.1-flash` retires on January 15, 2027 and `openai/gpt-image-2` on February 10, 2027.
- **Recraft V2** retires on December 31, 2026.
- **Nace AI:** added `drex-max-v1.2` and `drex-max-finance`. Its retired models now point to `drex-max-v2`.
- **Thinking Machines (Tinker):** added first-generation `inkling`, retired on December 14, 2026.
- **Azure** no longer gives a retirement date for `claude-sonnet-4-6` or `claude-opus-4-6`, so neither warns there.

### For maintainers
- inclusionAI, Recraft and Thinking Machines now follow their own official pages instead of OpenRouter's dates.
- New sync findings open a PR for review even when no data changed, and sync PRs link every change to its source.

### Examples
- Four new runnable examples, plus copy-paste CI configs in `examples/ci/`.

Full list: [CHANGELOG.md](https://github.com/Agentdrops/endofmodel/blob/v0.6.2/CHANGELOG.md)

