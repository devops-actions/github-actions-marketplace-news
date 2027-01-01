---
title: StudioMeyer RAG Docs Sync
date: 2027-01-01 09:49:31 +00:00
tags:
  - studiomeyer-io
  - GitHub Actions
draft: false
repo: https://github.com/studiomeyer-io/studiomeyer-rag-sync-action
marketplace: https://github.com/marketplace/actions/studiomeyer-rag-docs-sync
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action automates the synchronization of Markdown and text documentation from a GitHub repository to a StudioMeyer RAG archive using the public Model Context Protocol (MCP) endpoint. It supports syncing files based on specified glob patterns, handles document titles, content changes, revision conflicts, and retries network failures for error resilience.
---


Version updated for **https://github.com/studiomeyer-io/studiomeyer-rag-sync-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/studiomeyer-rag-docs-sync) to find the latest changes.

## Action Summary

This GitHub Action automates the synchronization of Markdown and text documentation from a GitHub repository to a StudioMeyer RAG archive using the public Model Context Protocol (MCP) endpoint. It supports syncing files based on specified glob patterns, handles document titles, content changes, revision conflicts, and retries network failures for error resilience.

## What's Changed

The shipped bundle now carries minimatch 11.0.31. Version 1.0.0 bundled minimatch 11.0.23, which has a known advisory. Workflows that use `@v1` get this version automatically.

Validation: 28 tests pass and the bundle in `dist/` matches a fresh build of the source.

Changes: https://github.com/studiomeyer-io/studiomeyer-rag-sync-action/pull/2 and https://github.com/studiomeyer-io/studiomeyer-rag-sync-action/pull/3.

