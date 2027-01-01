---
title: TrueSince Verify
date: 2027-01-01 11:04:45 +00:00
tags:
  - TrueSince
  - GitHub Actions
draft: false
repo: https://github.com/TrueSince/verify
marketplace: https://github.com/marketplace/actions/truesince-verify
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  TrueSince Verify automates the process of checking if a new log line complies with a structured privacy impact assessment (PIA). It compares two code changes in a repository, identifies any uncovered data flows, and checks that they align with approved policies. The action provides an annotation on the PR indicating which sections of the PIA cover the log, helping teams ensure their logging practices adhere to privacy regulations.
---


Version updated for **https://github.com/TrueSince/verify** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/truesince-verify) to find the latest changes.

## Action Summary

TrueSince Verify automates the process of checking if a new log line complies with a structured privacy impact assessment (PIA). It compares two code changes in a repository, identifies any uncovered data flows, and checks that they align with approved policies. The action provides an annotation on the PR indicating which sections of the PIA cover the log, helping teams ensure their logging practices adhere to privacy regulations.

## What's Changed

## Privacy reviews that keep up with code

Most privacy reviews happen before launch. Code changes every day afterward.

TrueSince Verify turns privacy approvals into machine-checkable contracts, helping engineering teams catch changes that fall outside the scope of an approved Privacy Impact Assessment (PIA).

For example, a privacy review might approve storing customer emails in a database while explicitly prohibiting them in debug logs. TrueSince can flag that violation directly in a pull request.

### What's included

- **Privacy contracts** — Define approved data flows, purposes, recipients, retention limits and AI usage in TOML.
- **Custom taxonomies** — Bring your organization's existing data classifications and labels.
- **Formal verification** — Generate independently replayable proofs using Lean 4.
- **Contract diff** — Identify when proposed changes expand or restrict previously approved permissions.
- **GitHub Action** — Surface privacy violations as inline pull request annotations.
- **Local execution** — Run verification locally or in Docker without a hosted service or API key.

### Getting started

```yaml
- uses: TrueSince/verify@v0.1.0
  with:
    flows: privacy/flows.json
    policy: privacy/pia.toml
    registry: privacy/registry.toml
```

- [Quickstart](https://truesince.ai/docs/)
- [From PIA to contract](https://truesince.ai/docs/workflow)
- [Input format and custom taxonomies](https://truesince.ai/docs/input-format)
- [GitHub Actions setup](https://truesince.ai/docs/cli#github-action)
- [What the proof covers](https://truesince.ai/docs/verification)
- [Interactive demo](https://truesince.ai/#demo)

### What's experimental

This is our first public release. Contract and observation formats may evolve as we learn from real-world deployments.

