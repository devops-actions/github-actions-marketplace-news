---
title: "Agent VCR check"
date: 2027-01-02 02:34:07 +00:00
tags:
  - "ajayvnkt"
  - GitHub Actions
draft: false
repo: "https://github.com/ajayvnkt/agent-vcr"
marketplace: "https://github.com/marketplace/actions/agent-vcr-check"
version: "v0.5.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "**Agent VCR is an AI-driven testing tool that records and plays back interactions between your application and third-party tools, helping you catch bugs related to unintended actions or missing checks in your tests. It automates the process of replaying recorded interactions to ensure consistency and reliability across environments.**"
---


Version updated for **https://github.com/ajayvnkt/agent-vcr** to version **v0.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-vcr-check) to find the latest changes.

## Action Summary

**Agent VCR is an AI-driven testing tool that records and plays back interactions between your application and third-party tools, helping you catch bugs related to unintended actions or missing checks in your tests. It automates the process of replaying recorded interactions to ensure consistency and reliability across environments.**

## What's Changed

## Test what changed in an agent run

Generate a Node regression test from a reviewed trace, then see which changes your own tests miss. In this release's [refund example](https://github.com/ajayvnkt/agent-vcr/blob/v0.5.0/docs/regression.md), the order rule catches two of sixteen synthetic changes. The exact generated test catches all sixteen.

- **Generate** writes an editable Node test. Use a freshly recorded candidate for each build.
- **Mutate** runs a trusted Node test file against changed traces and reports surviving changes. The library accepts a boolean callback for other test runners.
- **Capture** wraps OpenAI Agents JS and Vercel AI SDK execution callbacks. The examples use scripted models and simulated tools.
- **Timeline** compares two runs locally and highlights the first difference. The opt-in GitHub Action comment reports changed steps without argument values.
- **Python SDK** records sync and async tools and compares calls locally with Python 3.11+. Optional policy checks use Node.
- **VS Code** steps through calls and compares two trace files offline. Install the attached VSIX with “Extensions → Install from VSIX”.

Install with `npm install -D agent-vcr@0.5.0`. For Python, download the wheel below and run `python -m pip install agent_vcr_client-0.5.0-py3-none-any.whl`.

[Playground](https://huggingface.co/spaces/vnktajay/agent-vcr) · [Quick start](https://github.com/ajayvnkt/agent-vcr/blob/v0.5.0/README.md) · [Regression guide](https://github.com/ajayvnkt/agent-vcr/blob/v0.5.0/docs/regression.md)

Use sanitized traces. Tool dispatches alone cannot establish permission, success or backend effects. The offline playground ZIP includes the refund simulator and mutation lab.

