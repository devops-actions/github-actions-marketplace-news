---
title: "AgentGate release gate"
date: 2027-01-02 00:19:03 +00:00
tags:
  - "romit-23"
  - GitHub Actions
draft: false
repo: "https://github.com/romit-23/agentgate-action"
marketplace: "https://github.com/marketplace/actions/agentgate-release-gate"
version: "v0.4.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The GitHub Action `AgentGate-release-gate` is designed to automate the process of monitoring and ensuring that the performance of an LLM agent does not degrade. It compares the quality, tools used, retrieval, safety, cost, and latency of a pull request against those of the base branch on a golden dataset or adversarial security suite. If there is a statistically significant regression beyond a user-defined threshold, it blocks the pull request from merging. The action provides clear feedback in the form of an updating PR comment and an `AgentGate` check indicating whether the new version passes, warns, blocks, or if nothing could be compared."
---


Version updated for **https://github.com/romit-23/agentgate-action** to version **v0.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentgate-release-gate) to find the latest changes.

## Action Summary

The GitHub Action `AgentGate-release-gate` is designed to automate the process of monitoring and ensuring that the performance of an LLM agent does not degrade. It compares the quality, tools used, retrieval, safety, cost, and latency of a pull request against those of the base branch on a golden dataset or adversarial security suite. If there is a statistically significant regression beyond a user-defined threshold, it blocks the pull request from merging. The action provides clear feedback in the form of an updating PR comment and an `AgentGate` check indicating whether the new version passes, warns, blocks, or if nothing could be compared.

## What's Changed

Pins `romit-23/AgentGate/action@v0.4.0` ([`agentgate-ci` 0.4.0 on PyPI](https://pypi.org/project/agentgate-ci/0.4.0/)).

**No change to the action:** same inputs, same behaviour as v0.3.0.

New in `agentgate-ci` 0.4.0: `agentgate inspect-compare`, which compares two [Inspect](https://inspect.aisi.org.uk) eval logs sample by sample and says whether the second run is really worse. It is a separate command; this action doesn't use it. Guide: https://github.com/romit-23/AgentGate/blob/main/docs/inspect.md

There is no v0.3.1 of this action. `v0` now points at this release.

