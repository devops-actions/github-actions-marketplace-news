---
title: Treecreeper check
date: 2026-12-31 02:14:47 +00:00
tags:
  - treecreeper-dev
  - GitHub Actions
draft: false
repo: https://github.com/treecreeper-dev/check
marketplace: https://github.com/marketplace/actions/treecreeper-check
version: v1.2.4
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `treecreeper check`, automates the validation and verification of agent skills and MCP servers in a repository against the Treecreeper database. It helps identify any suspicious or malicious components by checking them against known patterns and reviewing changes for potential risks. The action allows for manual approval to create a lock file for ongoing checks, ensuring that only approved components are considered.
---


Version updated for **https://github.com/treecreeper-dev/check** to version **v1.2.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/treecreeper-check) to find the latest changes.

## Action Summary

This GitHub Action, `treecreeper check`, automates the validation and verification of agent skills and MCP servers in a repository against the Treecreeper database. It helps identify any suspicious or malicious components by checking them against known patterns and reviewing changes for potential risks. The action allows for manual approval to create a lock file for ongoing checks, ensuring that only approved components are considered.

## What's Changed

Adds `treecreeper submit <url>`: a signed-in person can add a public skill repository or a remote MCP server to the record by its address. The same can be done in a browser at https://treecreeper.dev/submit.

After the first read we go back to the address at least once a day. The component and its change history are public. Reviews are not published.
