---
title: Heimdall Self-Healing Code Repair
date: 2026-12-04 22:43:40 +00:00
tags:
  - stachenoisy
  - GitHub Actions
draft: false
repo: https://github.com/stachenoisy/Heimdall
marketplace: https://github.com/marketplace/actions/heimdall-self-healing-code-repair
version: 1.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Heimdall is an autonomous SRE platform that uses Gemini, Vertex AI, Ollama, and OpenRouter to automatically repair software issues. It captures failing test runs, inspects repository context, applies minimal deterministic patches in a sandbox, verifies fixes locally or in Docker containers, and optionally creates draft GitHub pull requests for maintenance.
---


Version updated for **https://github.com/stachenoisy/Heimdall** to version **1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/heimdall-self-healing-code-repair) to find the latest changes.

## Action Summary

Heimdall is an autonomous SRE platform that uses Gemini, Vertex AI, Ollama, and OpenRouter to automatically repair software issues. It captures failing test runs, inspects repository context, applies minimal deterministic patches in a sandbox, verifies fixes locally or in Docker containers, and optionally creates draft GitHub pull requests for maintenance.

## What's Changed

### Added

- **OpenRouter Provider (`src/llm/openrouter-provider.ts`):**
  - Added `OpenRouterProvider` (`--provider openrouter`, `OPENROUTER_API_KEY`, `--openrouter-url`, `--openrouter-site-url`, `--openrouter-app-name`) targeting OpenAI-compatible `/chat/completions` with `https:` enforcement (loopback HTTP allowed for tests), CR/LF header injection checks, `4 MiB` response caps, retry/backoff, and `SecretRedactor` + subprocess env stripping.
  - Added `action.yml`, `.env.example`, `heimdall bench`, `heimdall observe`, and `docs/PROVIDERS.md` support for `openrouter`.
- **Verifiable Evidence Hashes, Touched-File Scope Checks & Stateful Policy Versioning (`src/security/verification.ts`, `src/security/write-scope.ts`):**
  - Added SHA-256 execution output digests (`initialFailureHash`, `testOutputHash`, `verifyOutputHash`) via `hashExecutionOutput()` to `SafetySummary` and all JSON, Markdown/PR, and HTML reports.
  - Added per-file `touchedFileChecks` (`Touched Files vs. Write Scope` table) comparing every touched or blocked path against `--write-allow` and `WriteScopeGuard` rules directly inside draft PR bodies and reports.
  - Added `STATEFUL_POLICY_VERSION` (`1.0.0`) and `computeStatefulRulesetHash()` (`statefulPolicyVersion`, `statefulRulesetHash`, `extraStatefulPatterns`) so escalation decisions can be reproduced later.
- **Fully Local Ollama Quickstart (`docs/OLLAMA_QUICKSTART.md`):**
  - Added a standalone quickstart covering zero-egress `--provider ollama` + `--sandbox docker` setups, `7b`/`14b`/`32b` model sizing, local provenance, honest cloud vs. local expectations, and `heimdall bench --provider ollama` instructions.

