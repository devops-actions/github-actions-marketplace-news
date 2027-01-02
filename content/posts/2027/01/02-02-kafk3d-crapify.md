---
title: "crapifyme"
date: 2027-01-02 02:18:37 +00:00
tags:
  - "kafk3d"
  - GitHub Actions
draft: false
repo: "https://github.com/kafk3d/crapify"
marketplace: "https://github.com/marketplace/actions/crapifyme"
version: "v2.3.1"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Crapify is an open-source tool that helps developers identify missing tests by introducing realistic bugs into their codebase. It automates the process of checking if tests cover important parts of the code, ensuring that nobody notices when a bug is introduced. The tool supports various programming languages and can be used for both individual coding agents and larger teams to ensure thorough testing coverage."
---


Version updated for **https://github.com/kafk3d/crapify** to version **v2.3.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/crapifyme) to find the latest changes.

## Action Summary

Crapify is an open-source tool that helps developers identify missing tests by introducing realistic bugs into their codebase. It automates the process of checking if tests cover important parts of the code, ensuring that nobody notices when a bug is introduced. The tool supports various programming languages and can be used for both individual coding agents and larger teams to ensure thorough testing coverage.

## What's Changed

- Fewer harmless bugs in JavaScript and TypeScript: a boundary that moves in `i < n && list[i] < x` only reads past the end of the list, where the condition ends anyway
