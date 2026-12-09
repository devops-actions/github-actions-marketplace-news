---
title: Clearship release gate
date: 2026-12-09 07:08:48 +00:00
tags:
  - pyaichatbot
  - GitHub Actions
draft: false
repo: https://github.com/pyaichatbot/clearship
marketplace: https://github.com/marketplace/actions/clearship-release-gate
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the decision-making process in software releases by evaluating agent changes against a defined policy to prevent risky or non-compliant updates. It checks eval results and reports exact cases that block a release, allowing organizations to maintain high standards of quality and security in their product development workflows.
---


Version updated for **https://github.com/pyaichatbot/clearship** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/clearship-release-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the decision-making process in software releases by evaluating agent changes against a defined policy to prevent risky or non-compliant updates. It checks eval results and reports exact cases that block a release, allowing organizations to maintain high standards of quality and security in their product development workflows.

## What's Changed

Clearship v0.2.0 is the first usable release: a one-step GitHub Action that blocks an AI agent change when its eval evidence misses the agreed acceptance policy.

```yaml
- uses: pyaichatbot/clearship@2787ff2bca6313976f366bafa41470dcdd80fca5 # v0.2.0
  with:
    policy: agent-release.toml
    evidence: evidence.json
```

## What's new
- **One-step gate Action** (`pyaichatbot/clearship`). It runs the bundled, dependency-free CLI, writes the decision to the job summary, uploads the JSON report, and fails on a block (exit 1) or an execution error (exit 2). It needs Python 3.11+ on the runner and installs nothing.
- **PR comment publisher** (`pyaichatbot/clearship/publish`). This runs from a trusted `workflow_run` with least-privilege permissions and edits one bot comment in place.
- **GitLab CI component** (`templates/clearship-check`) for same-instance includes, with spec inputs and a digest-pinned image.
- Reference workflows for GitHub and GitLab, a release checklist, and a docs site at https://pyaichatbot.github.io/clearship/.

## Verified live
- GitHub: [blocked PR](https://github.com/pyaichatbot/clearship-demo/pull/1) and [passing PR](https://github.com/pyaichatbot/clearship-demo/pull/2) on pyaichatbot/clearship-demo, with the required check enforced.
- GitLab: blocked and passing MRs on self-managed GitLab CE 19.6.3 with "Pipelines must succeed".
- Not yet verified: GitLab Premium/Ultimate merged-results pipelines and merge queues.

## Pinning
Pin the full commit SHA of this release. `@v0.2.0` is the second option. A rolling `@v0` tag is not provided.

The PyPI package is still the 0.0.1 name reservation. A functional PyPI release will follow.

