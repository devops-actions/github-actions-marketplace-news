---
title: PII Leak Benchmark
date: 2026-12-30 00:18:43 +00:00
tags:
  - ninadphalak
  - GitHub Actions
draft: false
repo: https://github.com/ninadphalak/LLM-Shield-Proxy
marketplace: https://github.com/marketplace/actions/pii-leak-benchmark
version: v1.16.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  LLM-Shield-Proxy is a self-hosted HTTP proxy that replaces sensitive information like card numbers, emails, and other personal data before sending requests to LLM providers. It helps protect user privacy by modifying sensitive fields without needing to modify application code or infrastructure. The action automates the process of redacting PII before sending requests, ensuring compliance with data protection regulations and maintaining user confidentiality during AI interactions.
---


Version updated for **https://github.com/ninadphalak/LLM-Shield-Proxy** to version **v1.16.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pii-leak-benchmark) to find the latest changes.

## Action Summary

LLM-Shield-Proxy is a self-hosted HTTP proxy that replaces sensitive information like card numbers, emails, and other personal data before sending requests to LLM providers. It helps protect user privacy by modifying sensitive fields without needing to modify application code or infrastructure. The action automates the process of redacting PII before sending requests, ensuring compliance with data protection regulations and maintaining user confidentiality during AI interactions.

## What's Changed

llm-shield-proxy 1.16.0. Minor release with behaviour changes.

- Full notes: https://llmshieldproxy.com/docs/releases/1.16.0
- Upgrade page: https://llmshieldproxy.com/docs/upgrading

**Upgrade if you use more than one provider, a local model server, or a coding tool such as Claude Code, Codex CLI or Gemini CLI.** Upgrade also if you keep conversations at the provider with `previous_response_id`, count tokens per key, or scan replies.

**Before you upgrade**, check two things. If the proxy has `ANTHROPIC_API_KEY` or `GEMINI_API_KEY` and no `UPSTREAM_BASE_URL`, the path of each request now decides its provider. `TLS_CERT_FILE` and `TLS_KEY_FILE` must be set together: with only one of them, or with `CLIENT_CA_FILE` alone, the proxy will not start.

```bash
pip install --upgrade llm-shield-proxy
```

For Docker, run `docker pull ghcr.io/ninadphalak/llm-shield-proxy:latest` first. `docker run` does not update an image that is already on the machine.

For Helm: `helm upgrade llm-shield oci://ghcr.io/ninadphalak/charts/llm-shield-proxy --version 1.16.0 -f my-values.yaml`.

## New

- One proxy serves OpenAI, Anthropic and Gemini on one address. `EXTRA_PROVIDERS` adds local models and other providers next to them.
- `llm-shield-proxy agent claude` works with a claude.ai sign-in, and `llm-shield-proxy agent gemini` runs Gemini CLI with an API key.
- Follow-up turns in the Responses API get their values back without a session id.
- Token counts cover Anthropic, Gemini, Ollama and the Responses API too.
- `SHIELD_PROFILE` chooses how strict the proxy is with one setting: `strict`, `balanced` (the default) or `permissive`, or a profile file of your own.
- A setup skill helps a coding agent set the proxy up in your project.

## Behaviour changes

- A request for a provider that has no key gets HTTP 400 that names the setting. With several providers, so does a path that belongs to none of them. `UPSTREAM_BASE_URL` sends every request to one address.
- Values of Responses API turns are kept for the next turn, for 8 hours after their last use. `KEEP_VALUES_FOR_NEXT_TURN=false` turns this off.
- File uploads and websocket requests get an answer that says they are not supported, and nothing is sent.
- `GET /readyz` shows `"redis": "disabled"` when `REDIS_URL` is not set. It showed `"ok"`.
- Token totals can rise, because more replies are counted.

All changes, with the setting for each where there is one: [what changes for existing users](https://llmshieldproxy.com/docs/releases/1.16.0#what-changes-for-existing-users).

