---
title: peek-quantum
date: 2026-12-29 11:26:56 +00:00
tags:
  - xmpuspus
  - GitHub Actions
draft: false
repo: https://github.com/xmpuspus/peek-quantum
marketplace: https://github.com/marketplace/actions/peek-quantum
version: v0.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, peek-quantum, checks which side of an encryption connection uses post-quantum key exchange to protect data from quantum computers. It solves the problem of identifying outdated cryptographic methods in applications and server configurations that could be vulnerable. The action automates this process by comparing the default encryption protocols used by pip and a server, providing feedback on potential security risks and suggesting fixes or improvements.
---


Version updated for **https://github.com/xmpuspus/peek-quantum** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/peek-quantum) to find the latest changes.

## Action Summary

This GitHub Action, peek-quantum, checks which side of an encryption connection uses post-quantum key exchange to protect data from quantum computers. It solves the problem of identifying outdated cryptographic methods in applications and server configurations that could be vulnerable. The action automates this process by comparing the default encryption protocols used by pip and a server, providing feedback on potential security risks and suggesting fixes or improvements.

## What's Changed

Give Peek the host and port you need your test to reach. If the first connection goes to another service, `expect` with `run` returns STOP.

```sh
PEEK_REPORT=after.tsv sh peek.sh expect api.example.com run python app.py
```

Use your own host and a harmless command. Peek replays the first message and stops before the connection completes. A program can ignore the proxy and continue.

- Use `compare` to see which services changed across two builds. Incomplete reports give STOP.
- The GitHub Action accepts `expect` and `report`. Keep reports private. They can contain internal host names.
- [Use the Go example](https://github.com/xmpuspus/peek-quantum/blob/v0.5.0/docs/reports.md) to check a group from a completed request.
- [Check both release files](https://github.com/xmpuspus/peek-quantum/blob/v0.5.0/docs/upgrade.md) with a trusted copy of Paste and a public key you pinned separately.

For a fresh handshake in Go, use a new transport for the test. A pooled connection reports the group from its original handshake. Keep the same host spelling and CPU variant across runs. Discard interrupted runs, even if the program handled the signal and exited successfully. When a replay cannot reach the server, a BAD client result can leave the report incomplete.

## Check the release

Use [Paste 0.3.0](https://github.com/xmpuspus/paste-quantum/releases/tag/v0.3.0) or newer. Compare your independently pinned Minisign 2 public key with this one before using the signed list.

```
U0yKfrwBn602AS+kXn1eO0fKosHkf9QGPDAZt7W94TffqqKSbeC+uhKw
```

