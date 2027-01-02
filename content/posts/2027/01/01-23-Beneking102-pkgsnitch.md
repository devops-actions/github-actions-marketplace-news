---
title: "pkgsnitch"
date: 2027-01-01 23:46:42 +00:00
tags:
  - "Beneking102"
  - GitHub Actions
draft: false
repo: "https://github.com/Beneking102/pkgsnitch"
marketplace: "https://github.com/marketplace/actions/pkgsnitch"
version: "v0.4.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "pkgsnitch is a tool that helps developers understand the effects of upgrading dependencies before making changes. It runs both old and new versions of packages in isolated environments, monitors their behavior, and identifies what has changed. pkgsnitch supports multiple ecosystems (npm, Python, PHP, Rust, Go, Ruby, .NET, Java, C++) and provides features like checking behind pinned versions, generating tested update plans, and verifying the integrity of release candidates. It uses Docker containers and tracing to monitor system calls, DNS queries, and network connections during execution."
---


Version updated for **https://github.com/Beneking102/pkgsnitch** to version **v0.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pkgsnitch) to find the latest changes.

## Action Summary

pkgsnitch is a tool that helps developers understand the effects of upgrading dependencies before making changes. It runs both old and new versions of packages in isolated environments, monitors their behavior, and identifies what has changed. pkgsnitch supports multiple ecosystems (npm, Python, PHP, Rust, Go, Ruby, .NET, Java, C++) and provides features like checking behind pinned versions, generating tested update plans, and verifying the integrity of release candidates. It uses Docker containers and tracing to monitor system calls, DNS queries, and network connections during execution.

## What's Changed

In March 2026 two versions of axios carried a trojan. I rebuilt the behavior in a harmless form and ran pkgsnitch 0.3.0 on it: it only said `medium`, so a check would have passed. This release closes the gaps behind that. The whole story is at [pkgsnitch.benedikt-pkr.info/cases/axios](https://pkgsnitch.benedikt-pkr.info/cases/axios).

Still an early version: commands and the JSON layout may change before 1.0.

## Changed

- **Network tools inside a shell** (`sh -c "curl …"`) are now `critical`, just like a direct call.
- **A new dependency with an install script** is now `high` instead of `medium`. Such an update fails a check. If you want it, allow it in `.pkgsnitch-allow`.
- **Covering tracks is reported**: a package that deletes its own script after starting it, or replaces its own `package.json`, is rated `high`, even if helper programs do the work.
- **The sandbox contains `curl` and `wget`**, so scripts that use them show what they really try to reach.

## New

- [demo/axios-2026](https://github.com/Beneking102/pkgsnitch/tree/main/demo/axios-2026): the rebuild, plus twelve variants of it that run as tests with every change.
- [demo/chalk-2025](https://github.com/Beneking102/pkgsnitch/tree/main/demo/chalk-2025): a case pkgsnitch does not see, because the code only acts in a browser.

On the 100 packages of the weekly check, every verdict stayed the same.

## Install

Requires Docker. Download the binary for your platform below, or:

```
cargo install --git https://github.com/Beneking102/pkgsnitch --tag v0.4.0
```

As a GitHub Action: `uses: Beneking102/pkgsnitch@v0.4.0`. Where to put it: [docs/integration.md](https://github.com/Beneking102/pkgsnitch/blob/main/docs/integration.md). What it cannot tell you: [Limits](https://github.com/Beneking102/pkgsnitch#limits).

