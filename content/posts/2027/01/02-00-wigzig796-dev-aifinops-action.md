---
title: "AI FinOps Gate"
date: 2027-01-02 00:21:13 +00:00
tags:
  - "wigzig796-dev"
  - GitHub Actions
draft: false
repo: "https://github.com/wigzig796-dev/aifinops-action"
marketplace: "https://github.com/marketplace/actions/ai-finops-gate"
version: "v1.0.2"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "**AI FinOps Gate** is a GitHub Action that checks pull requests for potential LLM code risks, such as direct SDK calls inside loops or unbounded retries, which could lead to unexpected bill increases. It runs analysis on your GitHub Runner and provides alerts via PR comments, helping developers catch issues before merging their changes. The action supports customizing ignored rules and setting hard billing limits with AI providers."
---


Version updated for **https://github.com/wigzig796-dev/aifinops-action** to version **v1.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-finops-gate) to find the latest changes.

## Action Summary

**AI FinOps Gate** is a GitHub Action that checks pull requests for potential LLM code risks, such as direct SDK calls inside loops or unbounded retries, which could lead to unexpected bill increases. It runs analysis on your GitHub Runner and provides alerts via PR comments, helping developers catch issues before merging their changes. The action supports customizing ignored rules and setting hard billing limits with AI providers.

## What's Changed

## What's Changed

- Fixture & Rule Verification: Fixed parsing and encoding issues in `tests/fixtures/sample_agent.py` and verified detection of all 4 core rules (`UNBOUNDED_RETRY`, `MISSING_MAX_TOKENS`, `LLM_CALL_IN_LOOP`, `MISSING_AGENT_MAX_ITERATIONS`) while respecting `# aifinops: ignore` annotations.
- Shadow Proxy Logging: Verified `proxy_shadow.py` structured logging to `shadow_logs.jsonl` (`shadow_mode: true`, `repeat_cnt`, latency, and status pass-through) against a local mock upstream via `OPENAI_BASE_URL`.
- CI Regression Test: Updated `.github/workflows/self-test.yml` with an automated `sample_agent.py` regression check, enabled `main` push triggers, and enforced LF line endings via `.gitattributes`.
