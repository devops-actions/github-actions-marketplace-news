---
title: Memora Checks
date: 2026-12-30 00:26:31 +00:00
tags:
  - danielfullsite
  - GitHub Actions
draft: false
repo: https://github.com/danielfullsite/memora-checks
marketplace: https://github.com/marketplace/actions/memora-checks
version: v0.1.22
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Memora Checks is an open-source retrieval regression testing tool that automates the comparison of document search rankings between two versions of an AI system. It helps developers identify which documents have become less relevant due to changes in embeddings, chunking, reranking, or indexing. By comparing question-by-question and saving pairs for future updates, Memora Checks provides a mechanism for tracking changes in search performance over time without requiring manual QA.
---


Version updated for **https://github.com/danielfullsite/memora-checks** to version **v0.1.22**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/memora-checks) to find the latest changes.

## Action Summary

Memora Checks is an open-source retrieval regression testing tool that automates the comparison of document search rankings between two versions of an AI system. It helps developers identify which documents have become less relevant due to changes in embeddings, chunking, reranking, or indexing. By comparing question-by-question and saving pairs for future updates, Memora Checks provides a mechanism for tracking changes in search performance over time without requiring manual QA.

## What's Changed

**What broke once can be watched for good.** When a pull request makes a question lose its source, the comment has a link that opens GitHub with a small file ready. Commit it, and from then on losing that question fails the check.

- **It remembers.** If the question breaks again, the comment says in which pull request it broke before. If the pull request fixes it before anybody watches it, the comment still offers the link. [Guide](https://github.com/danielfullsite/memora-checks/blob/v0.1.22/docs/guides/pr-comment.md#watch-for-good-what-broke-once)
- **In the GitHub Action** it works with nothing else in your repository. Only the questions you watch can fail the check.
- **On your computer,** `memora-checks run --watch` writes those files for the drafts that got worse.
- Nothing is watched, and no check that passed can fail, until somebody adds one of those files.

`pip install --upgrade memora-checks`, or `danielfullsite/memora-checks@v0.1.22` in your workflow. Python only, npm stays at 0.1.17. [Changelog](https://github.com/danielfullsite/memora-checks/blob/v0.1.22/CHANGELOG.md).
