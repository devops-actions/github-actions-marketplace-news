---
title: "Diasso Scan"
date: 2027-01-02 10:01:32 +00:00
tags:
  - "diasso-dev"
  - GitHub Actions
draft: false
repo: "https://github.com/diasso-dev/diasso-scan"
marketplace: "https://github.com/marketplace/actions/diasso-scan"
version: "v0.5.48"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "Diasso Scan is an AI model usage scanning tool that identifies the AI vendors and models called in a codebase. It provides information on where these calls are made, including file and line numbers. If a vendor shuts down a model, it alerts users about the replacement model or service. The action runs on a public GitHub repo and generates reports with detailed insights into AI usage."
---


Version updated for **https://github.com/diasso-dev/diasso-scan** to version **v0.5.48**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/diasso-scan) to find the latest changes.

## Action Summary

Diasso Scan is an AI model usage scanning tool that identifies the AI vendors and models called in a codebase. It provides information on where these calls are made, including file and line numbers. If a vendor shuts down a model, it alerts users about the replacement model or service. The action runs on a public GitHub repo and generates reports with detailed insights into AI usage.

## What's Changed


- New: `diasso-scan lint .` only prints the lines that call a model that has stopped or stops in the next 90 days. There is a MegaLinter plugin and a pre-commit hook for it, see docs/megalinter.md.



