---
title: CodeOtter AI Code Review
date: 2026-12-31 18:28:33 +00:00
tags:
  - dharmeshgurnani
  - GitHub Actions
draft: false
repo: https://github.com/dharmeshgurnani/codeotter
marketplace: https://github.com/marketplace/actions/codeotter-ai-code-review
version: v0.18.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  CodeOtter is a self-hosted GitHub Action that automates AI-driven code reviews on local models. It provides 6 scores from 0 to 100 and up to 9 merge gates, allowing developers to quickly assess code changes without relying on external APIs or per-seat billing. The action supports various providers, including OpenAI and Ollama, for both local and remote models, making it versatile for different use cases.
---


Version updated for **https://github.com/dharmeshgurnani/codeotter** to version **v0.18.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/codeotter-ai-code-review) to find the latest changes.

## Action Summary

CodeOtter is a self-hosted GitHub Action that automates AI-driven code reviews on local models. It provides 6 scores from 0 to 100 and up to 9 merge gates, allowing developers to quickly assess code changes without relying on external APIs or per-seat billing. The action supports various providers, including OpenAI and Ollama, for both local and remote models, making it versatile for different use cases.

## What's Changed

## Changes

- **The self-check reads the code before it keeps a finding.** It used to score each finding against the diff alone, so it could not refute a claim the diff does not show, such as "this variable is unused" when line 400 uses it. When the model can read the repository, the self-check is now a second agent run with the review's read, grep and list tools, the PR description and the repository guidelines, and its steps show in the review transcript. A finding it could not confirm scores 5 at most ([Self-check](https://docs.codeotter.io/docs/review-features#self-check), #483).
- **Repository settings shows why a guide could not be read.** When `AGENTS.md` or `CLAUDE.md` cannot be read through the git server API, Repository settings shows the read error instead of saying the repository has no guide ([Repository guidelines](https://docs.codeotter.io/docs/repository-guidelines), #432).
- **Local models shows a failed runtime install.** A model on disk whose runtime failed to install was reported as ready. **Settings → System → Local models** now shows the error on the model row and in the **Runtimes** table, keeps **Download** enabled to retry and refuses **Use** ([Local GGUF sidecar](https://docs.codeotter.io/docs/local-gguf-sidecar), #432).
- **The sign-in page shows why sign-in methods could not be loaded.** When PocketBase could not list its sign-in methods, the sign-in page said sign-in was not configured yet. It now shows PocketBase's error ([Sign-in](https://docs.codeotter.io/docs/sign-in), #432).

Upgrade steps: [docs.codeotter.io](https://docs.codeotter.io/docs/docker-quickstart?utm_source=release&utm_medium=github-release#updates-and-rollback) · Every release: [codeotter.io/releases](https://codeotter.io/releases/?utm_source=release&utm_medium=github-release)

