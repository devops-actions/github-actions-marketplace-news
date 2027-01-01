---
title: Assembly Handoff Guard
date: 2027-01-01 02:23:14 +00:00
tags:
  - epistemedeus
  - GitHub Actions
draft: false
repo: https://github.com/epistemedeus/assembly-handoff-guard
marketplace: https://github.com/marketplace/actions/assembly-handoff-guard
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks assembly handoff between a BOM (Bill of Materials) and position CSV files. It compares parts to ensure correct placements and helps identify discrepancies, allowing for manual correction before sending the job to production. The action uses Python's standard library for comparison and provides JSON reports for further analysis or auditing.
---


Version updated for **https://github.com/epistemedeus/assembly-handoff-guard** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/assembly-handoff-guard) to find the latest changes.

## Action Summary

This GitHub Action checks assembly handoff between a BOM (Bill of Materials) and position CSV files. It compares parts to ensure correct placements and helps identify discrepancies, allowing for manual correction before sending the job to production. The action uses Python's standard library for comparison and provides JSON reports for further analysis or auditing.

## What's Changed

Two KiCad exports list the same six resistors. The bill of materials calls for **2k2 at R1**, but the placement file says **1k**.

Try the pair from the source archive with Python 3.9+. The first command stops on line 2 of each file. The second uses positions from the matching build and passes.

```sh
s=examples/shunt
python3 -I -S guard.py "$s/Trim.bom.csv" "$s/Base.pos.csv"
python3 -I -S guard.py "$s/Trim.bom.csv" "$s/Trim.pos.csv"
```

For a hand-fitted connector, [follow J1 from the approved job to the shop file](https://github.com/epistemedeus/assembly-handoff-guard/blob/v1.0.0/examples/connector/HANDOFF.md). The part stays on the order. The check confirms that only its placement went away.

[Check exports in GitHub Actions](https://github.com/epistemedeus/assembly-handoff-guard#github-actions) · [Compare two assembly quotes](https://tradeoff.epistemedeus.workers.dev/pcba?src=github)
