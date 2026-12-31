---
title: Treecreeper check
date: 2026-12-31 17:27:19 +00:00
tags:
  - treecreeper-dev
  - GitHub Actions
draft: false
repo: https://github.com/treecreeper-dev/check
marketplace: https://github.com/marketplace/actions/treecreeper-check
version: v1.2.6
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action "Treecreeper check" automates the process of verifying and auditing agent components, including skills and MCP servers, in a repository against the Treecreeper database. It helps ensure that these components are up-to-date and secure by checking their status, changes, and reviews. The action fails the workflow when there are flagged components or changes since approval, providing detailed reports on each component's status.
---


Version updated for **https://github.com/treecreeper-dev/check** to version **v1.2.6**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/treecreeper-check) to find the latest changes.

## Action Summary

The GitHub Action "Treecreeper check" automates the process of verifying and auditing agent components, including skills and MCP servers, in a repository against the Treecreeper database. It helps ensure that these components are up-to-date and secure by checking their status, changes, and reviews. The action fails the workflow when there are flagged components or changes since approval, providing detailed reports on each component's status.

## What's Changed

You can now sign in from the terminal without a GitHub account.

`treecreeper login` shows a code. Enter it at https://treecreeper.dev/connect after signing in there with Google or your email address, or enter it on GitHub as before. `treecreeper whoami` shows the address you used.

Naming an organisation with `--org` still takes GitHub, because GitHub confirms who belongs to it. Earlier versions keep working.
