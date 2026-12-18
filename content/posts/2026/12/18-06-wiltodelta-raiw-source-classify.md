---
title: RAIW AI Image Detector (CPU)
date: 2026-12-18 06:53:11 +00:00
tags:
  - wiltodelta
  - GitHub Actions
draft: false
repo: https://github.com/wiltodelta/raiw-source-classify
marketplace: https://github.com/marketplace/actions/raiw-ai-image-detector-cpu
version: v12
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This action automates the classification of AI source pipelines based on their providers and versions. It provides a unified model with 10 providers (`openai`, `google`, etc.) that can be used to detect source pipelines without decoding watermarks, focusing on complete generation and export pixel pipelines. The model is optimized for CPU usage and supports ONNX Runtime, making it suitable for real-time applications in image processing tasks like watermark detection or content analysis.
---


Version updated for **https://github.com/wiltodelta/raiw-source-classify** to version **v12**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/raiw-ai-image-detector-cpu) to find the latest changes.

## Action Summary

This action automates the classification of AI source pipelines based on their providers and versions. It provides a unified model with 10 providers (`openai`, `google`, etc.) that can be used to detect source pipelines without decoding watermarks, focusing on complete generation and export pixel pipelines. The model is optimized for CPU usage and supports ONNX Runtime, making it suitable for real-time applications in image processing tasks like watermark detection or content analysis.

## What's Changed

Pickle-free CPU-only multimodal weights `multi-provider-source-v12.npz` (61.34 MB, `allow_pickle=False`, `sha256=ea7cae972b4bd300653692a9a2ace5a88e6bd896a473c2424bf70cfdf2d53a77`).

- Hugging Face model card: https://huggingface.co/wiltodelta/raiw-source-classify
- Python package: `pip install "remove-ai-watermarks[source-classify]"`
- Standalone runner: `uv run https://raw.githubusercontent.com/wiltodelta/raiw-source-classify/main/infer.py <IMAGE> --json`
