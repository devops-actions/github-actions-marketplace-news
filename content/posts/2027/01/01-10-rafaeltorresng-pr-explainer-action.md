---
title: PR Explainer AI
date: 2027-01-01 10:48:25 +00:00
tags:
  - rafaeltorresng
  - GitHub Actions
draft: false
repo: https://github.com/rafaeltorresng/pr-explainer-action
marketplace: https://github.com/marketplace/actions/pr-explainer-ai
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action explains each pull request by generating an HTML report on one page, detailing changes in code, idea behind the modifications, real-world value, and potential issues. It helps reviewers understand the change before approving it. The action uses AI to provide explanations and can be installed with a simple configuration in the `.github/workflows/explain-pr.yml` file.
---


Version updated for **https://github.com/rafaeltorresng/pr-explainer-action** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pr-explainer-ai) to find the latest changes.

## Action Summary

This GitHub Action explains each pull request by generating an HTML report on one page, detailing changes in code, idea behind the modifications, real-world value, and potential issues. It helps reviewers understand the change before approving it. The action uses AI to provide explanations and can be installed with a simple configuration in the `.github/workflows/explain-pr.yml` file.

## What's Changed

The generated page is rebuilt around understanding a change. [See an example](https://rafaeltorres.dev/pr-explainer-action/report/) or [the project page](https://rafaeltorres.dev/pr-explainer-action/).

## Replace your workflow file

Copy the new file from the [README](https://github.com/rafaeltorresng/pr-explainer-action#install).

Version 1.1 wrote the page again on every push. Now new commits only mark it as outdated, and someone with write access comments `/explain` to write it again. That needs the `issue_comment` event, which the 1.1 file does not have. With the old file, the page is still written when a pull request is opened, but `/explain` does not start.

If your file uses `pull_request_target`, which the README showed in November and December, replace it as well. GitHub now [blocks that event by default](https://blog.github.com/changelog/2026-12-02-github-actions-will-block-pull-request-target-by-default-in-affected-public-repo/) in public repositories.

To stay on the previous version, use `rafaeltorresng/pr-explainer-action@v1.1.0`.

## What's new

- The page asks for a guess, follows one value through the old and the new code, shows each point beside its lines, and ends with a quiz.
- The code on the page is copied from the commit. References to lines that do not exist are dropped.
- A second pass compares the text with the diff and answers the quiz without seeing the marked answers. It roughly doubles the cost. Turn it off with `fact_check: false`.
- `/explain` writes the page again, also for pull requests from forks and those with merge conflicts.
- Anthropic, OpenAI, Gemini, xAI and Featherless work besides OpenRouter.

## What changes for existing users

- The default OpenRouter model is now `deepseek/deepseek-v4.1-flash`. Set `openrouter_model` or `ai_model` to use another one.
- The report is uploaded as an HTML file instead of a zip, unless `artifact_name` is set.

## Limits

The text can still be wrong: about 4% of the statements we checked were. Only OpenRouter and Featherless have been tested with real requests. See [how it was tested](https://github.com/rafaeltorresng/pr-explainer-action/blob/main/docs/review-limitations.md).

**Full Changelog**: https://github.com/rafaeltorresng/pr-explainer-action/compare/v1.1.0...v1.2.0

