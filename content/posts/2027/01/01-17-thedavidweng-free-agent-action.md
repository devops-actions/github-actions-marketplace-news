---
title: Free Agent Action
date: 2027-01-01 17:18:29 +00:00
tags:
  - thedavidweng
  - GitHub Actions
draft: false
repo: https://github.com/thedavidweng/free-agent-action
marketplace: https://github.com/marketplace/actions/free-agent-action
version: v2.0.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The Free Agent Action automates tasks like labeling new issues and extracting data from repositories by running an AI model within GitHub Actions. It doesn't require API keys or a GitHub App, making it user-friendly and simple to use. The action can handle different types of input formats, such as JSON or patch files, and is designed for both developers and non-technical users who want to integrate AI into their workflows without needing complex setup.
---


Version updated for **https://github.com/thedavidweng/free-agent-action** to version **v2.0.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/free-agent-action) to find the latest changes.

## Action Summary

The Free Agent Action automates tasks like labeling new issues and extracting data from repositories by running an AI model within GitHub Actions. It doesn't require API keys or a GitHub App, making it user-friendly and simple to use. The action can handle different types of input formats, such as JSON or patch files, and is designed for both developers and non-technical users who want to integrate AI into their workflows without needing complex setup.

## What's Changed

The action is now called Free Agent Action. Give a free AI model a prompt and your repository, and get text, JSON or a patch. Repairing a failed CI run is one use of it.

- `prompt`, `context`, `json` and `edit` are new. By default the model can only read the checkout.
- `api-key` is optional and works with any provider that OpenCode knows.
- The repair workflow takes a `prompt` too.
- If the free model is gone, the error lists the free models that are available.

To update from v1:

- GitHub does not redirect actions of a renamed repository. Change `ci-repair-action` to `free-agent-action`.
- The root action takes `failed-run` in place of `run-id`, and needs `edit: true` for a patch.
