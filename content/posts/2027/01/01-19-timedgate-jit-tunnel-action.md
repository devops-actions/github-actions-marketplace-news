---
title: TimedGate Ephemeral JIT Database & SSH Tunnel
date: 2027-01-01 19:08:41 +00:00
tags:
  - timedgate
  - GitHub Actions
draft: false
repo: https://github.com/timedgate/jit-tunnel-action
marketplace: https://github.com/marketplace/actions/timedgate-ephemeral-jit-database-ssh-tunnel
version: v1.3.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action automates the creation and management of ephemeral, encrypted PostgreSQL or SSH tunnels within GitHub Actions. It avoids storing sensitive credentials like database URLs or PEM keys in Secrets Manager by using TimedGate, a zero-trust security platform. The action supports both open-source PostgreSQL and commercial SSH tunneling modes, with options to export environment variables or `DATABASE_URL` for applications that do not use `PGPASSFILE`. It ensures secure session management and revokes access once the job completes or fails, preserving data privacy and minimizing security risks.
---


Version updated for **https://github.com/timedgate/jit-tunnel-action** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/timedgate-ephemeral-jit-database-ssh-tunnel) to find the latest changes.

## Action Summary

This GitHub Action automates the creation and management of ephemeral, encrypted PostgreSQL or SSH tunnels within GitHub Actions. It avoids storing sensitive credentials like database URLs or PEM keys in Secrets Manager by using TimedGate, a zero-trust security platform. The action supports both open-source PostgreSQL and commercial SSH tunneling modes, with options to export environment variables or `DATABASE_URL` for applications that do not use `PGPASSFILE`. It ensures secure session management and revokes access once the job completes or fails, preserving data privacy and minimizing security risks.

## What's Changed

Zero-dependency Node 20 GitHub Action for time-boxed, end-to-end encrypted PostgreSQL and OpenSSH tunnels in CI/CD with SHA-256-pinned `tg` v1.3.0 binaries and automatic post-job session revocation.
