---
title: LLM Model Sunset & AI Token FinOps Gate
date: 2026-12-30 01:50:25 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/llm-sunset-finops-gate
marketplace: https://github.com/marketplace/actions/llm-model-sunset-ai-token-finops-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the detection of retired or scheduled-retirement LLM model IDs and runaway AI token spend across OpenAI, Anthropic, Google Gemini/Vertex AI, AWS Bedrock, and Azure OpenAI. It provides a zero-dependency CLI and GitHub Action that checks codebases for these issues, outputs SARIF 2.1.0 reports, RFC 4180 CSV files, and deterministic JSON integrity envelopes, and generates a Markdown summary table for ease of auditing. The action includes 14 deterministic rules covering various common FinOps risks associated with AI model usage and token spending.
---


Version updated for **https://github.com/datadock-labs/llm-sunset-finops-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/llm-model-sunset-ai-token-finops-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the detection of retired or scheduled-retirement LLM model IDs and runaway AI token spend across OpenAI, Anthropic, Google Gemini/Vertex AI, AWS Bedrock, and Azure OpenAI. It provides a zero-dependency CLI and GitHub Action that checks codebases for these issues, outputs SARIF 2.1.0 reports, RFC 4180 CSV files, and deterministic JSON integrity envelopes, and generates a Markdown summary table for ease of auditing. The action includes 14 deterministic rules covering various common FinOps risks associated with AI model usage and token spending.

## What's Changed

Offline LLM model sunset/retirement, agent token-runaway & AI FinOps gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-llm-sunset-finops-gate.html
- Support: https://datadock-labs.github.io/support.html
