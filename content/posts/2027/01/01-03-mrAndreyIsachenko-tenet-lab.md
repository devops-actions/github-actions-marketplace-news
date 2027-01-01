---
title: Tenet Audit - Python & MCP Security Scanner
date: 2027-01-01 03:00:12 +00:00
tags:
  - mrAndreyIsachenko
  - GitHub Actions
draft: false
repo: https://github.com/mrAndreyIsachenko/tenet-lab
marketplace: https://github.com/marketplace/actions/tenet-audit-python-mcp-security-scanner
version: tenet-lab-v0.4.5
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Tenet Lab action is a tool designed to analyze and optimize LLMS (Large Language Models) such as Qwen. It quickly scans GPUs/VRAM and caches for Ollama & Hugging Face models, identifying potential issues like broken chat templates and corrupted GGUF files. The action repairs these issues in-place and provides detailed flags for configuring `llama-server` to run efficiently on various hardware configurations, ensuring optimal performance.
---


Version updated for **https://github.com/mrAndreyIsachenko/tenet-lab** to version **tenet-lab-v0.4.5**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tenet-audit-python-mcp-security-scanner) to find the latest changes.

## Action Summary

The Tenet Lab action is a tool designed to analyze and optimize LLMS (Large Language Models) such as Qwen. It quickly scans GPUs/VRAM and caches for Ollama & Hugging Face models, identifying potential issues like broken chat templates and corrupted GGUF files. The action repairs these issues in-place and provides detailed flags for configuring `llama-server` to run efficiently on various hardware configurations, ensuring optimal performance.

## What's Changed

- **PyPI Package:** https://pypi.org/project/tenet-lab/0.4.5/ (`pip install tenet-lab==0.4.5`)
- **Model Checkpoints & GGUFs (Hugging Face):** https://huggingface.co/tenet-lab
- **Technical Report & Benchmarks:** https://tenet-lab.org · DOI: [10.5281/zenodo.24845085](https://doi.org/10.5281/zenodo.24845085)
## What's Changed
* docs(edere): bump GitHub CLI badge on edere.html to v0.9.2 by @mrAndreyIsachenko in https://github.com/mrAndreyIsachenko/tenet-lab/pull/224
* fix(inspect): handle NVFP4 scale sidecars, mixed looped recipes & new ggml quants by @mrAndreyIsachenko in https://github.com/mrAndreyIsachenko/tenet-lab/pull/225
* fix(inspect,quant): guard hybrid linear-attn gates, Hyper-Connections & XL token_embd by @mrAndreyIsachenko in https://github.com/mrAndreyIsachenko/tenet-lab/pull/226
* feat(appsec,remote): harden OS sandbox namespaces/masks and add multi-lease CPU-safe idle watchdog by @mrAndreyIsachenko in https://github.com/mrAndreyIsachenko/tenet-lab/pull/227
* chore(release): bump tenet-lab v0.4.5 across SSOT manifests by @mrAndreyIsachenko in https://github.com/mrAndreyIsachenko/tenet-lab/pull/228


**Full Changelog**: https://github.com/mrAndreyIsachenko/tenet-lab/compare/tenet-lab-v0.4.4...tenet-lab-v0.4.5
