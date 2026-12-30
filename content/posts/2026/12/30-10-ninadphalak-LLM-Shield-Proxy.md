---
title: PII Leak Benchmark
date: 2026-12-30 10:15:45 +00:00
tags:
  - ninadphalak
  - GitHub Actions
draft: false
repo: https://github.com/ninadphalak/LLM-Shield-Proxy
marketplace: https://github.com/marketplace/actions/pii-leak-benchmark
version: v1.17.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  LLM-Shield-Proxy is a self-hosted Apache 2.0 HTTP proxy that replaces sensitive information (such as personal names and credit card numbers) in requests before they reach your LLM provider, enhancing data privacy and security. It provides a simple interface to protect against PII redaction across various APIs like OpenAI, Anthropic, and Claude, with options for customizable name models or services.
---


Version updated for **https://github.com/ninadphalak/LLM-Shield-Proxy** to version **v1.17.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pii-leak-benchmark) to find the latest changes.

## Action Summary

LLM-Shield-Proxy is a self-hosted Apache 2.0 HTTP proxy that replaces sensitive information (such as personal names and credit card numbers) in requests before they reach your LLM provider, enhancing data privacy and security. It provides a simple interface to protect against PII redaction across various APIs like OpenAI, Anthropic, and Claude, with options for customizable name models or services.

## What's Changed

llm-shield-proxy 1.17.0. Minor release with behaviour changes.

- Full notes: https://llmshieldproxy.com/docs/releases/1.17.0
- Upgrade page: https://llmshieldproxy.com/docs/upgrading

**Upgrade if your requests hold JSON as text, as tool calls, tool results and coding agents do**, or if your texts have letters outside English. Upgrade also if you call the guard API with JSON text, or want to redact texts from Python without a server.

**Before you upgrade:** nothing to change. No setting is added, renamed or removed. If you use Redis, upgrade all replicas together.

```bash
pip install --upgrade llm-shield-proxy
```

For Docker, run `docker pull ghcr.io/ninadphalak/llm-shield-proxy:latest` first. `docker run` does not update an image that is already on the machine.

For Helm: `helm upgrade llm-shield oci://ghcr.io/ninadphalak/charts/llm-shield-proxy --version 1.17.0 -f my-values.yaml`.

## New

- `from llm_shield_proxy import Shield` redacts a text and restores the reply, streamed or not, from Python and without a server. It takes one text at a time and does not replace names of people. [What it covers](https://llmshieldproxy.com/docs/guides/python-call).
- Guides for [Haystack](https://llmshieldproxy.com/docs/guides/haystack), [Dify](https://llmshieldproxy.com/docs/guides/dify), an [Open WebUI](https://llmshieldproxy.com/docs/guides/open-webui) filter, and [routers and aggregators](https://llmshieldproxy.com/docs/guides/routers-and-aggregators).

## Behaviour changes

- A character written as `\uXXXX` is read as that character when the proxy looks for personal data, also in JSON inside JSON. A value that holds such characters is replaced whole.
- A text that holds such escapes is scanned a second time, so it takes longer. The same holds for JSON text that writes a slash as `\/`.
- A value written with JSON escapes comes back as the value itself in the arguments of a tool call and in a reply that is JSON. Text for a file-editing tool keeps the spelling of the file.
- The input of a Claude tool call is restored the same way in a whole reply and in a streamed one.
- In JSON text, a line break or a tab before a value stays as it was sent, and a value with percent signs or HTML entities ends before the escape after it.

All changes: [what changes for existing users](https://llmshieldproxy.com/docs/releases/1.17.0#what-changes-for-existing-users).

