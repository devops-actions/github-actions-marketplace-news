---
title: Sawbuck debt gate
date: 2026-12-06 14:44:11 +00:00
tags:
  - sawbuck-ai
  - GitHub Actions
draft: false
repo: https://github.com/sawbuck-ai/sawbuck
marketplace: https://github.com/marketplace/actions/sawbuck-debt-gate
version: v0.2.15
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Sawbuck GitHub Action automates and improves the verification process in Claude Code by ensuring that changes are verified solely based on their source code, rather than relying on AI-generated rules or context from previous runs. It helps prevent gamed wins and provides clear explanations of why tests pass or fail. The action offers commands to check for violations, attach to a repository, or run checks on pull requests, all without involving AI models.
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.2.15**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

The Sawbuck GitHub Action automates and improves the verification process in Claude Code by ensuring that changes are verified solely based on their source code, rather than relying on AI-generated rules or context from previous runs. It helps prevent gamed wins and provides clear explanations of why tests pass or fail. The action offers commands to check for violations, attach to a repository, or run checks on pull requests, all without involving AI models.

## What's Changed

- 0.2.15: a protected rule can ask you
- LIMITS: an agent's standing contract edit can set a rule to ask from the next prompt (the second read's finding; words approved 2026-12-05; the code fix is for 0.2.16)
- tests: the Python npx claim makes its own bare environment (CI runs the suite under npm test, whose INIT_CWD reached the Python test on both sides)
- check: a gamed verdict from the gate alone names the guard, and says why when the contract is not committed
- hold: a joined question says "Approve only if you asked for it, not the agent." once, at the end (his word, 2026-12-03)
- fix: an approval ends when the next prompt takes a fresh start
- fix: what the 0.2.15 regressions read found in the ask
- LIMITS: a rule set to ask, where it asks and where it does not (words approved 2026-12-03)
- tests: the ask's limits are held by tests (nothing asked in Codex; an approval written into the guard by hand is honored)
- fix: the check names an approval, and the send-back leads with the approved content
- feat: a protected rule can ask the person in the session (contract --ask)
- lock: sawbuck 0.2.14
