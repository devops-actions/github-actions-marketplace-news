---
title: Novitora Convert
date: 2026-12-30 10:00:17 +00:00
tags:
  - novitora
  - GitHub Actions
draft: false
repo: https://github.com/novitora/novitora-convert-action
marketplace: https://github.com/marketplace/actions/novitora-convert
version: v1.2.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the conversion, compression, merging, splitting, and editing of various file formats using the Novitora API. It handles word documents to PDFs, images to WebP, smaller PDFs, and subtitles in videos. The action outputs results in a folder of the workspace, ready for further actions such as uploading, committing, or publishing. The action also supports caching results to improve efficiency by avoiding redundant processing of unchanged files.
---


Version updated for **https://github.com/novitora/novitora-convert-action** to version **v1.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/novitora-convert) to find the latest changes.

## Action Summary

This GitHub Action automates the conversion, compression, merging, splitting, and editing of various file formats using the Novitora API. It handles word documents to PDFs, images to WebP, smaller PDFs, and subtitles in videos. The action outputs results in a folder of the workspace, ready for further actions such as uploading, committing, or publishing. The action also supports caching results to improve efficiency by avoiding redundant processing of unchanged files.

## What's Changed

- **`cache: true`** keeps the results in GitHub's cache. A later run takes those of all unchanged files from there: without
  an upload, a wait or credits. Whoever can read the repository can read its cache, so it is off until you ask for it.
- **A red mark at each file that failed,** with the reason, and a yellow one for a remark such as a missing font. GitHub
  shows ten of each, so the tenth counts the rest.
- **The table on the page of the run** has the size before and after, the credits, what came from the cache, and the sums.
- **A line in `files` that begins with `!`** takes files away.
- **`without-key: skip`** keeps a pull request from a fork green. The page of the run says that nothing was converted.
- **`if-no-files-found`** is `error`, `warn` or `ignore`.
- **The output `json-file`** is the path of a file with the list of results, for one that is too long for a variable.

## [1.2.0](https://github.com/novitora/novitora-convert-action/compare/v1.1.6...v1.2.0) (2026-12-30)

### Features

* convert only what changed, and mark each file that failed ([#15](https://github.com/novitora/novitora-convert-action/issues/15)) ([17023ff](https://github.com/novitora/novitora-convert-action/commit/17023ff4c34a5c50ed22288ea54a63e44e3da0f3))

