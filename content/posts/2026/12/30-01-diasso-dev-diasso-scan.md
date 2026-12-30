---
title: Diasso Scan
date: 2026-12-30 01:29:11 +00:00
tags:
  - diasso-dev
  - GitHub Actions
draft: false
repo: https://github.com/diasso-dev/diasso-scan
marketplace: https://github.com/marketplace/actions/diasso-scan
version: v0.5.36
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Diasso Scan automates the detection and reporting of AI models used in a codebase. It identifies which vendors and models are being called, including their file locations and line numbers, helping users understand the AI dependencies of their projects. The tool also generates an AI subprocessor list and draft answers to AI questionnaire rows, aiding security reviews by providing detailed insights into vendor usage.
---


Version updated for **https://github.com/diasso-dev/diasso-scan** to version **v0.5.36**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/diasso-scan) to find the latest changes.

## Action Summary

Diasso Scan automates the detection and reporting of AI models used in a codebase. It identifies which vendors and models are being called, including their file locations and line numbers, helping users understand the AI dependencies of their projects. The tool also generates an AI subprocessor list and draft answers to AI questionnaire rows, aiding security reviews by providing detailed insights into vendor usage.

## What's Changed


- The terminal output now shows a file and line for each vendor. So you know where to look first.
- If you give it a GitHub link, it now tells you where to scan that repo in the browser. You just got a path error before.
- We missed some calls in Rust. One was a Bedrock host built with the `format` macro and then passed on in a struct. The other was a Vertex AI address that the code picks in an `if`. Both were in aichat, and they show up as called now.
- We missed three search vendors in a Kotlin app, gpt_mobile. It passes the address to a class with a field like `endpointUrl`. That counts as a call now.
- gpt-researcher calls MiniMax, and we said it didn't. The address was in a Python table that the code reads with `.get()`. That works now.
- Leonardo.Ai and Vultr Serverless Inference are found now. So is Roboflow.
- Google Cloud Translation, Document AI and Dialogflow are found now. So is Amazon Rekognition.



