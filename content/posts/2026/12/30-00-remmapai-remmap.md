---
title: RemMap AI Security Scan
date: 2026-12-30 00:31:08 +00:00
tags:
  - remmapai
  - GitHub Actions
draft: false
repo: https://github.com/remmapai/remmap
marketplace: https://github.com/marketplace/actions/remmap-ai-security-scan
version: v0.21.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  RemMap is a tool that automates security scanning and compliance verification across AI agents, MCP configurations, skills, Dockerfiles, and CI files. It uses SARIF 2.1.0, OCSF 1.3.0 Security Finding, and OWASP Agentic/MCP Top 10 tagging to detect and report security findings in a repository.
---


Version updated for **https://github.com/remmapai/remmap** to version **v0.21.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/remmap-ai-security-scan) to find the latest changes.

## Action Summary

RemMap is a tool that automates security scanning and compliance verification across AI agents, MCP configurations, skills, Dockerfiles, and CI files. It uses SARIF 2.1.0, OCSF 1.3.0 Security Finding, and OWASP Agentic/MCP Top 10 tagging to detect and report security findings in a repository.

## What's Changed

## RemMap v0.21.0

### Bring Your Own Model (BYOM) Module (Opt-In)
- **OpenAI-compatible provider layer (`remmap.llm`)**: connects to any OpenAI-compatible `/v1/chat/completions` endpoint with built-in presets for Ollama, LM Studio, llama.cpp, vLLM, and OpenAI, configured via `.remmap.toml` `[llm]` and CLI flags (`--llm triage|explain|expand`). Pure Python stdlib HTTP keeps core installs lean (`remmap[llm]` optional extra also supported). Off by default; emits a clear notice when targeting a non-local endpoint; reads API keys only from environment variable names.
- **Triage mode (`--llm triage`)**: sends bounded code snippets and rule metadata for structured JSON verdicts (`likely_true`, `likely_noise`, `unsure`) with strict validation, retries, and `unsure` fallback. Advisory by default; deterministic findings are never dropped unless `--llm-suppress-noise` is set (and suppressed findings remain in JSON/SARIF reports).
- **Explain & fix mode (`--llm explain`)**: generates plain-language explanations and minimal unified diffs (output-only by default; opt-in `--llm-apply-fixes` applies clean repo-confined diffs).
- **Expand mode (`--llm expand`)**: opt-in read-only investigation with four allow-listed, repo-confined tools (`read_file_range`, `search_repo`, `find_references`, `run_rule`), emitting evidence-verified `model_suggestions` separated from deterministic findings.
- **Prompt-injection defenses**: random per-request delimiter fencing, invisible/bidi Unicode stripping, reuse of RemMap runtime hardening detectors, and guards preventing suppression or auto-patching of findings whose snippets contain injection signals.
- **Surfaces & docs**: CLI (`remmap scan --llm ...`), JSON/SARIF 2.1.0 properties, `remmap.embed.assist_findings`, MCP server `assist_findings` tool, and `docs/BRING-YOUR-OWN-MODEL.md`.

### Passive Site Exposure Checks
- `remmap site` adds passive exposure checks shared with the remmap.com checker plus rules `SIT015`, `SIT016`, and `SIT017`.

### Verification
- 843 unit and integration tests passing on Python 3.10–3.12 (including 95/95 adversarial and 29/29 benign runtime hardening checks).
- Evaluated on 50 hand-labeled findings across 5 public AI/MCP repos with local OpenAI-compatible models (`qwen3-coder:30b`: 82.0% overall agreement, 0 fallbacks; `qwen3.8:27b`: 97.3% decisive agreement).


