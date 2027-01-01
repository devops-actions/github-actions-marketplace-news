---
title: Nobody Builds Alone
date: 2027-01-01 09:20:20 +00:00
tags:
  - kishormorol
  - GitHub Actions
draft: false
repo: https://github.com/kishormorol/nobody-builds-alone
marketplace: https://github.com/marketplace/actions/nobody-builds-alone
version: v0.3.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action analyzes the dependency graph of a given repository to identify common contributors across multiple upstream repositories and provides visualizations to explore connections between them. It helps users understand who has contributed to their project and can be used to discover relationships between different projects or to visualize dependencies in a more intuitive manner.
---


Version updated for **https://github.com/kishormorol/nobody-builds-alone** to version **v0.3.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nobody-builds-alone) to find the latest changes.

## Action Summary

This GitHub Action analyzes the dependency graph of a given repository to identify common contributors across multiple upstream repositories and provides visualizations to explore connections between them. It helps users understand who has contributed to their project and can be used to discover relationships between different projects or to visualize dependencies in a more intuitive manner.

## What's Changed

Generate open-source credits from a public GitHub project. The Action creates an animated SVG for your README, can track changes between samples, and can produce a standalone HTML credits reel for a release.

### Get started

Use Node.js 22 or later on a Linux runner. Add these steps to a workflow job for a public repository with a supported root manifest.

```yaml
steps:
  - uses: actions/setup-node@v4
    with:
      node-version: 22
  - uses: kishormorol/nobody-builds-alone@v0.3.1
    id: credits
```

The default output is `nobody-builds-alone.svg`. The `accounts` output counts unique GitHub accounts in the sample. The Action does not commit changes on its own.

### What changed in v0.3.1

This release adds a quickstart, updates both example workflows and clarifies the Action description. The sampling logic is unchanged.

[Weekly README and release workflows](https://github.com/kishormorol/nobody-builds-alone/blob/v0.3.1/ACTION.md) · [Try a public repo](https://kishormorol.github.io/nobody-builds-alone/)

The sample covers up to 100 records per upstream repository across at most ten sources. These records reflect upstream history and cannot establish authorship of code in a particular release.

