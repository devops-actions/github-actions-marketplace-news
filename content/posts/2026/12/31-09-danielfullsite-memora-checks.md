---
title: Memora Checks
date: 2026-12-31 09:38:31 +00:00
tags:
  - danielfullsite
  - GitHub Actions
draft: false
repo: https://github.com/danielfullsite/memora-checks
marketplace: https://github.com/marketplace/actions/memora-checks
version: v0.1.26
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Memora Checks is an open-source retrieval regression testing tool designed to help developers verify if their AI models are still retrieving relevant documents after making updates. It compares two versions of a model's ranking and identifies which sources were lost in the transition. Users can compare two rankings directly on their browser or save pairs for future reference.
---


Version updated for **https://github.com/danielfullsite/memora-checks** to version **v0.1.26**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/memora-checks) to find the latest changes.

## Action Summary

Memora Checks is an open-source retrieval regression testing tool designed to help developers verify if their AI models are still retrieving relevant documents after making updates. It compares two versions of a model's ranking and identifies which sources were lost in the transition. Users can compare two rankings directly on their browser or save pairs for future reference.

## What's Changed

**`memora-checks init` now works on small projects whose search refuses to return more results than it has documents.** BM25S does this, so with fewer than ten documents, 0.1.25 stopped with an error.

- **It asks for what your search accepts:** `init` says so when it finds the limit. Every later run finds it again, so you change nothing when you add or remove documents.
- **It still names what was lost:** if a pull request removes a document that a question needs, the check names that question and its source.
- **Other errors stay the same:** when your search fails for another reason, you see that error, as before.

`init` now announces up to 80 calls to your search for the default 12 questions, not 70. Projects already set up keep working the same. `pip install memora-checks==0.1.26`. Python only: the GitHub Action does the same as before, and npm stays at 0.1.17. [Changelog](https://github.com/danielfullsite/memora-checks/blob/v0.1.26/CHANGELOG.md).
