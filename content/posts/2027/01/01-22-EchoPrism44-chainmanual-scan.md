---
title: "ChainManual Scan"
date: 2027-01-01 22:55:20 +00:00
tags:
  - "EchoPrism44"
  - GitHub Actions
draft: false
repo: "https://github.com/EchoPrism44/chainmanual-scan"
marketplace: "https://github.com/marketplace/actions/chainmanual-scan"
version: "v0.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "ChainManual Scan is a free and open-source tool that automates the verification of JavaScript and TypeScript examples in Markdown files against their corresponding package versions. It helps identify broken examples by checking them with the latest published version of the packages they import, including those from other projects like wagmi, ethers, or login SDKs. The action runs on GitHub Actions, allowing developers to schedule regular checks to catch potential breaking changes before they impact user documentation."
---


Version updated for **https://github.com/EchoPrism44/chainmanual-scan** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/chainmanual-scan) to find the latest changes.

## Action Summary

ChainManual Scan is a free and open-source tool that automates the verification of JavaScript and TypeScript examples in Markdown files against their corresponding package versions. It helps identify broken examples by checking them with the latest published version of the packages they import, including those from other projects like wagmi, ethers, or login SDKs. The action runs on GitHub Actions, allowing developers to schedule regular checks to catch potential breaking changes before they impact user documentation.

## What's Changed

ChainManual Scan checks JavaScript and TypeScript examples in Markdown and MDX against the npm packages they import. It catches type errors without running the examples.

- Check the latest packages or pin versions to match your SDK.
- Review findings by file and line in Markdown and JSON reports.
- Set `fail-on-empty: true` to flag scans with no checkable examples.

### GitHub Actions

Add this step after checkout to scan the `docs` folder.

```yaml
- uses: EchoPrism44/chainmanual-scan@v0.1.0
  with:
    path: docs
```
