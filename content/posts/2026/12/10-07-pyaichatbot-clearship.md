---
title: Clearship release gate
date: 2026-12-10 07:23:23 +00:00
tags:
  - pyaichatbot
  - GitHub Actions
draft: false
repo: https://github.com/pyaichatbot/clearship
marketplace: https://github.com/marketplace/actions/clearship-release-gate
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Clearship is a release gate that blocks changes based on AI evaluations. It automates the process of verifying that a policy has been met and protects against regressions by blocking changes where evidence does not meet the agreed-upon criteria. The key capabilities include analyzing AI evaluation results, detecting critical failures, and preventing rollbacks based on changing bar policies.
---


Version updated for **https://github.com/pyaichatbot/clearship** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/clearship-release-gate) to find the latest changes.

## Action Summary

Clearship is a release gate that blocks changes based on AI evaluations. It automates the process of verifying that a policy has been met and protects against regressions by blocking changes where evidence does not meet the agreed-upon criteria. The key capabilities include analyzing AI evaluation results, detecting critical failures, and preventing rollbacks based on changing bar policies.

## What's Changed

## Clearship 0.7.0: Langfuse adapter

`clearship adapt langfuse` turns a Langfuse experiment (dataset run) and the scores on each trace into Clearship evidence. A case passes only when every `--require` rule holds, so one gate can combine all three kinds of Langfuse trace evaluator:

- LLM-as-a-judge (numeric): `--require "task_solved>=0.8"`
- Code evaluator (boolean): `--require right_tools`
- Decision model (categorical): `--require "outcome=@expectedOutput.outcome"`

If a score is missing because an evaluator didn't run, if a score name appears twice, if a rule doesn't fit the score type, if the file mixes experiments, or if a page is missing, the command exits 2 rather than passing the case. Checked against a real export from self-hosted Langfuse 4.95.0 with Python SDK 5.3.0. See the [integration guide](https://pyaichatbot.github.io/clearship/integration/#langfuse-experiments).

No changes to the policy, the evidence schema or the GitHub Action. The Action pin for v0.6.0 keeps working.

`pip install clearship==0.7.0`

