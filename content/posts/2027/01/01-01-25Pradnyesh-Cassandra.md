---
title: Cassandra Smart Contract Audit
date: 2027-01-01 01:50:23 +00:00
tags:
  - 25Pradnyesh
  - GitHub Actions
draft: false
repo: https://github.com/25Pradnyesh/Cassandra
marketplace: https://github.com/marketplace/actions/cassandra-smart-contract-audit
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the AI audit of Solidity smart contracts. It checks for bugs in parallel, provides detailed reports with quotes from the contract code, and helps identify unchecked areas in the audit process. The action integrates with Slither and Foundry to perform audits on a copy of the contract without shell access.
---


Version updated for **https://github.com/25Pradnyesh/Cassandra** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cassandra-smart-contract-audit) to find the latest changes.

## Action Summary

This GitHub Action automates the AI audit of Solidity smart contracts. It checks for bugs in parallel, provides detailed reports with quotes from the contract code, and helps identify unchecked areas in the audit process. The action integrates with Slither and Foundry to perform audits on a copy of the contract without shell access.

## What's Changed

## New

- **Audit a whole project.** `uv run cassandra audit path/to/project` lists the contract files and the rough cost. Add `--yes` to start the audits, one file after another. Tests, scripts, mocks and dependencies are left out, and `--sarif` writes one file for all of them.
- **State variables and inheritance are checked too.** Agents must now quote a real line from them, as they already do for functions. Before, reports only listed them as not proven.
- **Easier with a keyboard or screen reader.** On the report page, "Show line" moves to that line, quoted lines say their number, and a file that cannot be read says so.

The website and the README were also reworked.

## Updating

- GitHub Action: change the version to `25Pradnyesh/Cassandra@v1.1.0`. The inputs are the same, and it still audits one contract per run.
- On your computer: `git pull`, then `uv run cassandra setup`.
- In JSON reports, each contract that has state variables or inheritance now adds a name such as `Treasury.state and inheritance` next to its functions. The row "contract-level code" is gone.

## Good to know

- **The published scores are older than this version.** The agents' instructions changed, and nothing was measured again. A small trial, one run each on seven small contracts, six of them written for it: agents explained all three planted bugs (before: one, the other two were only Slither alerts) and raised no false alarm on the three fixed versions.
- A quote shows that the agent had the line, not that its reasoning is right. For state variables and inheritance, one quoted line counts for the whole block.
- Each file is audited on its own, with its imports as background. A bug that needs two contracts together can be missed.
- Exploits are not confirmed, and a clean report does not prove that a contract has no bugs.
- Each file costs about 90,000 input tokens, and its source code is sent to your model provider.
- The action was only tried with a stand-in for the API, not with a real one. Full audits were run on Windows 11. On Linux only the tests and the action's trial run, and macOS was not tried.

All scores and limits are in the [README](https://github.com/25Pradnyesh/Cassandra/blob/v1.1.0/README.md#measured-results). To start, see [Run it](https://github.com/25Pradnyesh/Cassandra/blob/v1.1.0/README.md#run-it).

[All changes since 1.0.0](https://github.com/25Pradnyesh/Cassandra/compare/v1.0.0...v1.1.0)

