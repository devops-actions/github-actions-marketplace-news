---
title: incident2chaos coverage badge
date: 2026-12-12 14:44:37 +00:00
tags:
  - yogeshramaswamy608
  - GitHub Actions
draft: false
repo: https://github.com/yogeshramaswamy608/incident2chaos
marketplace: https://github.com/marketplace/actions/incident2chaos-coverage-badge
version: v0.4.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `incident2chaos` GitHub Action generates Chaos experiments based on real cloud incidents by analyzing post-incident reports. It identifies primary faults that can be reproduced using either Chaos Mesh or LitmusChaos and outputs ready-to-run experiments, categorized as direct injectable, approximate, or not injectable. The tool provides a codebook of 437 public post-incident reports from Microsoft Azure, Google Cloud, and GitHub, mapping each to their respective fault classes.
---


Version updated for **https://github.com/yogeshramaswamy608/incident2chaos** to version **v0.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/incident2chaos-coverage-badge) to find the latest changes.

## Action Summary

The `incident2chaos` GitHub Action generates Chaos experiments based on real cloud incidents by analyzing post-incident reports. It identifies primary faults that can be reproduced using either Chaos Mesh or LitmusChaos and outputs ready-to-run experiments, categorized as direct injectable, approximate, or not injectable. The tool provides a codebook of 437 public post-incident reports from Microsoft Azure, Google Cloud, and GitHub, mapping each to their respective fault classes.

## What's Changed

The Krkn output.

- `incident2chaos generate --tool krkn` writes Krkn scenario files, one per fault class. `--out-dir` writes each to its own file with `krkn-config.yaml`, the entries for Krkn's `chaos_scenarios`. Each file carries the report's link, the fault class and the author's Krkn line for it as comments.
- The files follow the author's own Krkn line for each of the 20 fault classes (`src/incident2chaos/data/krkn_mapping.json`): 10 direct, 8 approximation, 2 none (F4 and F13), checked against Krkn commit 4d67540. Codebook version 3, its mapping to Chaos Mesh and LitmusChaos, and every figure of the corpus are unchanged.
- `incident2chaos coverage --tool krkn`: 183 of the 429 in-scope reports that state their primary fault, 42.7 percent (38.1 to 47.4), have a primary fault Krkn injects directly.
- `incident2chaos faults --tool krkn` prints the 20 lines. New options for the Krkn files: `--cloud`, `--vpc-id`, `--subnet`, `--service`, `--path`.
- `tools/krkn_check.py` reads every file with Krkn's own configuration classes. The workflow `krkn end-to-end` ran every file that a kind cluster can take with Krkn itself: 14 of 14.

