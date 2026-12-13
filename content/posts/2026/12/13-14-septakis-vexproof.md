---
title: vexproof
date: 2026-12-13 14:54:39 +00:00
tags:
  - septakis
  - GitHub Actions
draft: false
repo: https://github.com/septakis/vexproof
marketplace: https://github.com/marketplace/actions/vexproof
version: v1.0.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  vexproof is a GitHub Action that analyzes security findings in package dependencies to produce VEX, CycloneDX, and OpenVEX documents. It checks if vulnerabilities from scanner outputs have actually shipped in the application's build output, providing machine-readable "not affected" statements with evidence. This helps maintain accurate security documentation and provides additional insights for stakeholders like auditors and customers.
---


Version updated for **https://github.com/septakis/vexproof** to version **v1.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vexproof) to find the latest changes.

## Action Summary

vexproof is a GitHub Action that analyzes security findings in package dependencies to produce VEX, CycloneDX, and OpenVEX documents. It checks if vulnerabilities from scanner outputs have actually shipped in the application's build output, providing machine-readable "not affected" statements with evidence. This helps maintain accurate security documentation and provides additional insights for stakeholders like auditors and customers.

## What's Changed

The first stable release. The code is that of 1.0.0-beta.18; what changes is the promise: from here, everything
`docs/CONTRACT.md` lists is stable for the whole 1.x line.

### Changed
- **The contract (`docs/CONTRACT.md`) says what can change within 1.x.** A stricter verdict is never a breaking
  change: when a release finds that a proof was not enough, a finding it used to settle stays `in_triage`, and
  a build it used to accept can be refused, in a minor or patch release, with the change named in the changelog.
  Listed properties and options can gain new values. The JavaScript API (`import … from 'vexproof'`), the
  wording of messages, a statement's `detail` text and the report's HTML are not part of the contract.
- The contract now covers the bundler plugins and their options, the inputs and outputs of the GitHub Action,
  the rules file format, and that module maps, rules files, baselines and license keys of one 1.x release work
  with every later one. `test/contract.test.js` checks the plugin options and the Action's inputs against the
  code.


