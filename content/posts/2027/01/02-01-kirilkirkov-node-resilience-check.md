---
title: "ResilienceCheck"
date: 2027-01-02 01:58:32 +00:00
tags:
  - "kirilkirkov"
  - GitHub Actions
draft: false
repo: "https://github.com/kirilkirkov/node-resilience-check"
marketplace: "https://github.com/marketplace/actions/resiliencecheck"
version: "v0.2.0"
dependentsNumber: "0"
actionType: "Node"
nodeVersion: "24"
actionSummary: "ResilienceCheck is an open-source CLI that automatically tests a Node.js service's resilience and robustness under various failure conditions, such as slow clients, failing dependencies, simultaneous requests, `SIGTERM` handling, and concurrency violations. It starts the service locally, attaches a small runtime agent, and simulates failures to identify issues like event loop blocking, ignored stream backpressure, retry storms, broken graceful shutdowns, and violated concurrency invariants. The tool reports these problems directly in the console or as JSON output, exiting with a non-zero status when any check fails."
---


Version updated for **https://github.com/kirilkirkov/node-resilience-check** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/resiliencecheck) to find the latest changes.

## Action Summary

ResilienceCheck is an open-source CLI that automatically tests a Node.js service's resilience and robustness under various failure conditions, such as slow clients, failing dependencies, simultaneous requests, `SIGTERM` handling, and concurrency violations. It starts the service locally, attaches a small runtime agent, and simulates failures to identify issues like event loop blocking, ignored stream backpressure, retry storms, broken graceful shutdowns, and violated concurrency invariants. The tool reports these problems directly in the console or as JSON output, exiting with a non-zero status when any check fails.

## What's Changed

This release fixes cases where a check passed without testing anything. Some checks are stricter now, so a run that passed before can fail.

**New**
- `--strict` (Action input `strict`): warnings also fail the run
- `backpressure.exclude`: leave out streams unrelated to the response
- `retryStorm.callsPerRequest`: for endpoints that call a dependency more than once

**Fixed**
- Concurrency: a scenario with no successful request no longer passes
- Graceful shutdown: detects services that hang on open keep-alive connections
- Event loop: warns about rare long delays and no longer misses blocking at the start
- Backpressure: ignores stdout and stderr

Full list: [CHANGELOG](https://github.com/kirilkirkov/node-resilience-check/blob/v0.2.0/CHANGELOG.md)
