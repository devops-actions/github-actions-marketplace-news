---
title: Runner Cost Guard
date: 2027-01-01 02:24:21 +00:00
tags:
  - epistemedeus
  - GitHub Actions
draft: false
repo: https://github.com/epistemedeus/runner-cost-guard
marketplace: https://github.com/marketplace/actions/runner-cost-guard
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Runner Cost Guard is a GitHub Action that calculates the cost of adding macOS to a build pipeline, comparing it with running two Python versions on Ubuntu. It helps identify potential compute costs associated with macOS, allowing users to adjust their workflows to minimize costs while maintaining functionality. The action provides insights into timeout increases and monthly usage projections for both scenarios, enabling informed decision-making regarding AWS costs.
---


Version updated for **https://github.com/epistemedeus/runner-cost-guard** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/runner-cost-guard) to find the latest changes.

## Action Summary

Runner Cost Guard is a GitHub Action that calculates the cost of adding macOS to a build pipeline, comparing it with running two Python versions on Ubuntu. It helps identify potential compute costs associated with macOS, allowing users to adjust their workflows to minimize costs while maintaining functionality. The action provides insights into timeout increases and monthly usage projections for both scenarios, enabling informed decision-making regarding AWS costs.

## What's Changed

A two-version Python matrix picks up a second operating system. How much does that one line add?

In the included private-repository example, two macOS jobs add **$1.86 per run** at their 15-minute timeouts. Keep both Linux versions and add just one macOS job to bring the increase to **$0.93**. A $1 increase limit blocks the first change and accepts the second.

Run both examples from the source archive with Python 3.9+.

```sh
python3 -I -S -B guard.py --visibility private --limit 1 --base examples/base.yml examples/proposed.yml
python3 -I -S -B guard.py --visibility private --limit 1 --base examples/base.yml examples/smoke.yml
```

The first command exits 1 by design. Use [the pull request check](https://github.com/epistemedeus/runner-cost-guard#check-a-pull-request) to see the job and matrix line behind the change, or [compare your measured runtimes](https://tradeoff.epistemedeus.workers.dev/ci?src=github) in a browser.
