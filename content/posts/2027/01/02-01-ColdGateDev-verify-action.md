---
title: "Coldgate Verify"
date: 2027-01-02 01:42:17 +00:00
tags:
  - "ColdGateDev"
  - GitHub Actions
draft: false
repo: "https://github.com/ColdGateDev/verify-action"
marketplace: "https://github.com/marketplace/actions/coldgate-verify"
version: "v0.1.3"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action, Coldgate Verify, checks an AI coding agent's \"tests pass\" claim before a change lands. It automates the process of verifying tests, detecting test tampering, replaying PostgreSQL migrations with RLS and role checks, and publishing a signed Proof Receipt bound to the commit SHA. The action supports multiple platforms (GitHub, Gitea) and can be configured to block pull requests based on verification outcomes."
---


Version updated for **https://github.com/ColdGateDev/verify-action** to version **v0.1.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/coldgate-verify) to find the latest changes.

## Action Summary

This GitHub Action, Coldgate Verify, checks an AI coding agent's "tests pass" claim before a change lands. It automates the process of verifying tests, detecting test tampering, replaying PostgreSQL migrations with RLS and role checks, and publishing a signed Proof Receipt bound to the commit SHA. The action supports multiple platforms (GitHub, Gitea) and can be configured to block pull requests based on verification outcomes.

## What's Changed

Updates default Coldgate CLI version to `coldgate@0.1.2` (includes exact `io.github.ColdGateDev/coldgate` Official MCP Registry `mcpName` alongside all Waves 0-2 improvements).
