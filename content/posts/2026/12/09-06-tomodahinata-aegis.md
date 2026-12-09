---
title: Aegis Supabase RLS access diff
date: 2026-12-09 06:55:42 +00:00
tags:
  - tomodahinata
  - GitHub Actions
draft: false
repo: https://github.com/tomodahinata/aegis
marketplace: https://github.com/marketplace/actions/aegis-supabase-rls-access-diff
version: v1.1.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Aegis is a GitHub Action that statically checks Supabase RLS policies and Next.js authorization code in pull requests, ensuring no new database access changes are introduced. It comments on PRs with insights into widening permissions, helping to catch regressions before merging.
---


Version updated for **https://github.com/tomodahinata/aegis** to version **v1.1.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aegis-supabase-rls-access-diff) to find the latest changes.

## Action Summary

Aegis is a GitHub Action that statically checks Supabase RLS policies and Next.js authorization code in pull requests, ensuring no new database access changes are introduced. It comments on PRs with insights into widening permissions, helping to catch regressions before merging.

## What's Changed

Aegis GitHub Action v1.1.0 (`tomodahinata/aegis@v1`), running @aegiskit/cli 0.5.0.

Security fixes. v1.0.0 could report "no change" for a real widening when:
- the pull request opened again what the base branch had closed since it was opened (wrong base commit);
- two policies had names that differ only by case or by quotes inside the name, or a policy with a name over 63 bytes was dropped by the shorter name PostgreSQL stores;
- two Supabase projects in one repository had a table and policy of the same name.
The first fix applies to the default checkout, as of each run.

If you used v1.0.0, upgrade, then compare each migration pull request merged since with the commit before it: `npx @aegiskit/cli@latest diff --base <merge>^1 --head <merge>`. One comparison over the whole period does not show access that was closed and then opened again within it. Run `aegis scan` again too: it missed findings on policies with such names.

New:
- `scan: false` runs the access delta alone. The shortest workflow is in the README.
- `fetch-depth: 2` is enough.
- A pull request that changes no access gets no new comment.
- The comment links to what to do with each verdict, and shows names from the pull request as plain text.

A clean result means nothing was detected in what Aegis models. It does not say that a migration is safe.


