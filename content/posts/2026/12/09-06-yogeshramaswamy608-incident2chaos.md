---
title: incident2chaos coverage badge
date: 2026-12-09 06:46:37 +00:00
tags:
  - yogeshramaswamy608
  - GitHub Actions
draft: false
repo: https://github.com/yogeshramaswamy608/incident2chaos
marketplace: https://github.com/marketplace/actions/incident2chaos-coverage-badge
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action helps developers automate chaos experiments based on real cloud incidents by leveraging Chaos Mesh or LitmusChaos tools. It uses a dataset of post-incident reports to generate corresponding experiments, which can be used to reproduce the faults described in the incidents. The action is particularly useful for testing and improving the robustness of cloud systems.
---


Version updated for **https://github.com/yogeshramaswamy608/incident2chaos** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/incident2chaos-coverage-badge) to find the latest changes.

## Action Summary

This GitHub Action helps developers automate chaos experiments based on real cloud incidents by leveraging Chaos Mesh or LitmusChaos tools. It uses a dataset of post-incident reports to generate corresponding experiments, which can be used to reproduce the faults described in the incidents. The action is particularly useful for testing and improving the robustness of cloud systems.

## What's Changed

The GitHub Action release. A team adds the coverage badge to its own repository with one step in a workflow:

```yaml
- uses: yogeshramaswamy608/incident2chaos@v0.3.0
  with:
    reports: postmortems/coded
```

The badge reads "Primary faults we can inject: A of S (P%)": of the team's coded postmortems that state a primary fault, how many name a fault that Chaos Mesh or LitmusChaos injects directly. When no report states a primary fault, the step fails and the badge is grey, "No primary faults stated". With `min-share` set, the step fails when the share is below it.

The step runs no fault experiment, reads no secret or token, and writes no file but the badge. The coded corpus, the codebook and the coverage command are unchanged. The full list of changes is in CHANGELOG.md.
