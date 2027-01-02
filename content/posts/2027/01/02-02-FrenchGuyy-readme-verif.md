---
title: "readme-verif"
date: 2027-01-02 02:08:46 +00:00
tags:
  - "FrenchGuyy"
  - GitHub Actions
draft: false
repo: "https://github.com/FrenchGuyy/readme-verif"
marketplace: "https://github.com/marketplace/actions/readme-verif"
version: "v0.2.11"
dependentsNumber: "0"
actionType: "Node"
nodeVersion: "24"
actionSummary: "The README-verif GitHub Action checks if commands and files mentioned in a README exist. It compares JavaScript commands (npm run, pnpm run, yarn run) against their respective package.json files, verifies short forms like start, dev, build, test, and makes targets. The action lists missing commands or files as issues in the commit status of pull requests and pushes."
---


Version updated for **https://github.com/FrenchGuyy/readme-verif** to version **v0.2.11**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/readme-verif) to find the latest changes.

## Action Summary

The README-verif GitHub Action checks if commands and files mentioned in a README exist. It compares JavaScript commands (npm run, pnpm run, yarn run) against their respective package.json files, verifies short forms like start, dev, build, test, and makes targets. The action lists missing commands or files as issues in the commit status of pull requests and pushes.

## What's Changed

**The tool now checks `npm test` and `npm start`.** Before, it only read npm commands with `run`.

**New**
- `npm test` and `npm start` are checked in READMEs, even translated ones, and in documents about the work on the project, such as `CONTRIBUTING.md`
- Elsewhere, these two commands are often examples, so the tool says nothing

**12 fixes**

Makefiles are better understood. Before, a single unusual line, such as `include .env`, was enough for the tool to say nothing about the whole file.

And there are fewer false alarms, for example with:
- files that the text says may be missing, such as "if present"
- files from an old tag or from another repository
- commands given as examples
- pages made by the site of an Elixir project
- numbered design notes: only their links are checked

Trained on more than 1,300 new projects.

