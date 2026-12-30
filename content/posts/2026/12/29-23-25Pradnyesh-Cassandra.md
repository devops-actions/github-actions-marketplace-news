---
title: Cassandra Smart Contract Audit
date: 2026-12-29 23:46:49 +00:00
tags:
  - 25Pradnyesh
  - GitHub Actions
draft: false
repo: https://github.com/25Pradnyesh/Cassandra
marketplace: https://github.com/marketplace/actions/cassandra-smart-contract-audit
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Cassandra is an open-source AI auditor for Solidity smart contracts that helps developers identify and address security vulnerabilities. It automates the process of auditing smart contracts by checking for potential bugs, reentrancy attacks, and other issues, providing clear reports on what was found, checked, and not checked in the contract. The tool uses a combination of code analysis, natural language processing, and machine learning to detect vulnerabilities and ensure that developers are aware of the risks associated with their smart contracts.
---


Version updated for **https://github.com/25Pradnyesh/Cassandra** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cassandra-smart-contract-audit) to find the latest changes.

## Action Summary

Cassandra is an open-source AI auditor for Solidity smart contracts that helps developers identify and address security vulnerabilities. It automates the process of auditing smart contracts by checking for potential bugs, reentrancy attacks, and other issues, providing clear reports on what was found, checked, and not checked in the contract. The tool uses a combination of code analysis, natural language processing, and machine learning to detect vulnerabilities and ensure that developers are aware of the risks associated with their smart contracts.

## What's Changed

## What it does

Cassandra is an open-source AI auditor for Solidity smart contracts (unrelated to Apache Cassandra). It runs Slither and six AI agents, one per kind of bug, and a judge that challenges their findings. Agents must quote a real line from each function they claim to check, and ordinary code compares the quote with the file.

## What you can do with it

- Audit a Solidity contract from the command line or local web page, showing what was found, checked, and not checked.
- Resolve imports via `foundry.toml`, `remappings.txt`, `lib/`, and `node_modules/` so Slither compiles them and agents read them as background.
- Check another AI tool's report against a contract to see which functions quote real code.
- Use a signed-in AI tool (Codex, Antigravity for Gemini, or Claude Code), or any OpenAI-style API with your own key.
- Write findings as SARIF, and audit a contract on pull requests with the [GitHub Action](https://github.com/25Pradnyesh/Cassandra/blob/v1.0.0/docs/github-action.md).

## How to start

See the [README](https://github.com/25Pradnyesh/Cassandra#run-it) for setup and commands. You need git, uv, and a signed-in AI tool (Codex CLI by default) or an API key. The local web page also needs Node 22.12 or newer.

## Measured results

One run each. Except for the last line, the scores were measured before the 24 December engine fixes and before import support.

- **Quote check (3 contracts, 44 functions damaged on purpose):** 6 of 44 were still marked as checked. Without quotes it was 27 of 44.
- **Contracts it had never seen (12 with a bug, 12 clean):** 12 of 12 bugs found, 1 of 12 clean contracts flagged, 5 of 12 if minor notes count. Slither, with its low-severity alerts hidden, found 11 of 12 and flagged none. That is no measured advantage.
- **Money logic bugs (10 contracts with a bug and 10 without, written by an AI model):** 8 of 10 bugs found, 7 of 10 after reading each hit. 4 of 10 clean contracts were flagged.
- **Real audited contracts, each file alone (28 files, 35 bugs confirmed by auditors, run with Gemini):** 22 of 35 found. After the official fix none of 32 was reported again, but hints in the fixed files make that weak evidence.
- **The same contracts inside their projects, with imports:** 28 of 35 found (95% CI 0.64-0.90; Gemini for the 21 shorter files, Codex for the 7 longest). After the fix 2 were reported again, and in both the code still has the flaw. More than the imports changed since the first run, so this does not prove that imports made the difference.

## Known limits

- Exploits are not confirmed. A clean report does not prove that a contract has no bugs: for 9 of the 10 real bugs that finished audits of the first run missed, the agents had proven that they read the function.
- Only the contract you name is audited. Imported files are read as background, linked folders (pnpm) only when they stay inside the project, and state variables and inheritance are listed as not proven.
- Full audits were run on Windows 11. On Linux only the tests run, and macOS was not tried.
- The API support and the GitHub Action were only tried with a stand-in for the API, not with a real one.
- An audit costs quota or money: about 90,000 input tokens for a small contract.
- Source code is sent to your model provider, and Gemini's web search cannot be switched off, so avoid it for contracts you do not trust.

## Licence

MIT for Cassandra's code and project files. Downloaded benchmark contracts and audit texts keep their own licences.

