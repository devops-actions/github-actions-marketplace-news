---
title: Novitora Convert
date: 2026-12-30 01:58:02 +00:00
tags:
  - novitora
  - GitHub Actions
draft: false
repo: https://github.com/novitora/novitora-convert-action
marketplace: https://github.com/marketplace/actions/novitora-convert
version: v1.1.5
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the conversion, compression, merging, splitting, and editing of files using the Novitora API. It supports various tools such as word to PDF conversion, picture compression, smaller PDFs, and adding subtitles to videos. Users can specify input files, output format, and tool options through YAML inputs, and the results are stored in a folder ready for further actions like uploading or committing changes.
---


Version updated for **https://github.com/novitora/novitora-convert-action** to version **v1.1.5**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/novitora-convert) to find the latest changes.

## Action Summary

This GitHub Action automates the conversion, compression, merging, splitting, and editing of files using the Novitora API. It supports various tools such as word to PDF conversion, picture compression, smaller PDFs, and adding subtitles to videos. Users can specify input files, output format, and tool options through YAML inputs, and the results are stored in a folder ready for further actions like uploading or committing changes.

## What's Changed

- **Half a result is never saved as if it were whole:** a ZIP that a network cut on its way, a file that came in part, and one that
  something on the way packed. The action goes on where it stopped, or says what is wrong.
- **A job is only done when its result is there.** When an answer does not list the result, the action asks for it.
- **Pauses are the ones that the API asks for,** at least a second.
- **A message cannot colour the log or the summary:** control characters in it are left out.
- **Errors say more and give away less:** the name of the file, the address that did not answer and what to look at, but no link and no
  broken JSON of an answer that did not come from the API.

## [1.1.5](https://github.com/novitora/novitora-convert-action/compare/v1.1.4...v1.1.5) (2026-12-29)

### Bug Fixes

* raise the Node.js library to 1.7.5 ([#12](https://github.com/novitora/novitora-convert-action/issues/12)) ([61194ad](https://github.com/novitora/novitora-convert-action/commit/61194adb2b8812b4c7c796995e880737e07b05a8))

