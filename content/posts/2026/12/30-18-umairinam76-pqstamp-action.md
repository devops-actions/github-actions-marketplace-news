---
title: PQStamp migration inventory
date: 2026-12-30 18:22:15 +00:00
tags:
  - umairinam76
  - GitHub Actions
draft: false
repo: https://github.com/umairinam76/pqstamp-action
marketplace: https://github.com/marketplace/actions/pqstamp-migration-inventory
version: v0.2.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action, PQStamp migration inventory, lists cryptography dependencies and algorithm declarations in a Node.js workspace using the runner's Node 24 runtime. It writes counts and a report to the job summary and never installs or runs the target's dependencies or scripts. The action provides a quick start guide and documentation on how to use it.
---


Version updated for **https://github.com/umairinam76/pqstamp-action** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pqstamp-migration-inventory) to find the latest changes.

## Action Summary

This GitHub Action, PQStamp migration inventory, lists cryptography dependencies and algorithm declarations in a Node.js workspace using the runner's Node 24 runtime. It writes counts and a report to the job summary and never installs or runs the target's dependencies or scripts. The action provides a quick start guide and documentation on how to use it.

## What's Changed

Review Node.js project metadata in CI with a read-only job summary. The Action runs without installing the target project, executing its code or calling external APIs. It reports selected declarations and dependencies for migration planning. It does not certify security or runtime use.

[Setup and inputs](https://github.com/umairinam76/pqstamp-action/blob/v0.2.0/README.md) · [Coverage limits](https://github.com/umairinam76/pqstamp-action/blob/v0.2.0/AUDIT.md) · [Smoke test](https://github.com/umairinam76/pqstamp-action/actions/runs/52735888159)

Pin the tested revision in a workflow after checkout:

```yaml
- uses: umairinam76/pqstamp-action@c2040a6903ecd8689d86afc08fafb728f043806e
  with:
    directory: .
    fail-on-review: 'false'
```
