---
title: Vibeshield Security Scan
date: 2026-12-31 09:19:00 +00:00
tags:
  - Xclusive09
  - GitHub Actions
draft: false
repo: https://github.com/Xclusive09/vibeshield
marketplace: https://github.com/marketplace/actions/vibeshield-security-scan
version: v1.4.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Vibeshield is a vulnerability-as-a-Service tool that scans codebases using local static analysis and escalates only high-signal candidates to LLM review. It optimizes both cost and accuracy by running AST filtering first and selectively targeting security audits for critical findings. The action can be used in CI to gate pull requests and generates reports in Markdown, JSON, and SARIF formats.
---


Version updated for **https://github.com/Xclusive09/vibeshield** to version **v1.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vibeshield-security-scan) to find the latest changes.

## Action Summary

Vibeshield is a vulnerability-as-a-Service tool that scans codebases using local static analysis and escalates only high-signal candidates to LLM review. It optimizes both cost and accuracy by running AST filtering first and selectively targeting security audits for critical findings. The action can be used in CI to gate pull requests and generates reports in Markdown, JSON, and SARIF formats.

## What's Changed

AI-assisted development has changed how software gets built. Developers ship faster, but insecure coding patterns can slip into production just as quickly.

VibeShield helps development teams identify and investigate potential security vulnerabilities through a hybrid scanning engine that combines local static analysis with targeted AI-powered security reviews.

### Catch risky patterns early

VibeShield performs local AST-based analysis to identify security-sensitive code paths before escalating relevant findings for deeper investigation.

### AI-powered security investigation

Use OpenAI, Anthropic, Gemini, or locally hosted Ollama models to investigate suspicious code, classify severity, and produce actionable security findings.

### Reduce unnecessary AI costs

Instead of sending entire codebases to an LLM, VibeShield uses local analysis to identify relevant code paths first. Only selected candidates proceed to deeper AI investigation.

### Privacy-first scanning

Run VibeShield entirely locally with Ollama and supported local models. Your source code stays on your machine without requiring a paid cloud AI API.

### Developer-friendly reporting

Generate Markdown, JSON, and SARIF reports to support security reviews, automated workflows, and vulnerability tracking.

**VibeShield makes security analysis a practical part of everyday development, not something teams remember after deployment.**
