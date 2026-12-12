---
title: Aegis Supabase RLS access diff
date: 2026-12-12 22:46:58 +00:00
tags:
  - tomodahinata
  - GitHub Actions
draft: false
repo: https://github.com/tomodahinata/aegis
marketplace: https://github.com/marketplace/actions/aegis-supabase-rls-access-diff
version: v1.3.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Aegis is a GitHub Action that statically checks Supabase RLS policies, grants, and Next.js authorization code in a CI workflow. It comments on pull requests when there are changes to access permissions that widen existing grants or add new permissions. The action aims to catch regressions in RLS and authorization before merging by comparing the state of the repository with the previous commit or main branch.
---


Version updated for **https://github.com/tomodahinata/aegis** to version **v1.3.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aegis-supabase-rls-access-diff) to find the latest changes.

## Action Summary

Aegis is a GitHub Action that statically checks Supabase RLS policies, grants, and Next.js authorization code in a CI workflow. It comments on pull requests when there are changes to access permissions that widen existing grants or add new permissions. The action aims to catch regressions in RLS and authorization before merging by comparing the state of the repository with the previous commit or main branch.

## What's Changed

Aegis GitHub Action v1.3.0 (`tomodahinata/aegis@v1`), running @aegiskit/cli 0.7.0.

Upgrade note: the scan can now fail where it passed before. `aegis scan` (which the Action runs with `scan: true`, the default) has two new rules for views in `public` that run with their owner's rights while `anon` or `authenticated` can still reach them. They are named after the Supabase database linter checks they match:
- `rls/security-definer-view` (HIGH; lint 0010): a view without `security_invoker`. The RLS of the tables it reads does not filter what an API caller gets through it. Unlike lint 0010, it also reports a view whose `SELECT` is revoked while `INSERT`, `UPDATE` or `DELETE` stays open.
- `rls/materialized-view-in-api` (MEDIUM; lint 0016): a materialized view, which can have neither RLS nor `security_invoker`. It fails the run only with `severity: MEDIUM` or lower.

A finding is at high confidence only when the migrations certainly grant `SELECT` (or `ALL`) on the view to `anon`, `authenticated` or `PUBLIC`. A pg_dump baseline's `GRANT ALL ON TABLE … TO anon` counts. Medium- and low-confidence findings fail the run only with `strict: true`. To clear a finding, do one of these:
- run the view as the caller (PostgreSQL 15+): `alter view public.<name> set (security_invoker = true);`, and repeat `with (security_invoker = true)` in every later `create or replace view` of it;
- revoke it: `revoke all on public.<name> from …;`, naming the roles the finding's remediation lists;
- after review, accept it: `npx @aegiskit/cli scan --update-baseline`, then commit `aegis-baseline.json`.

`docs/coverage.md` lists what lowers the confidence and which `REVOKE` clears a finding.

Security fix. v1.2.0 (cli 0.6.0, policy-diff 0.4.0) reported these grants to `anon` or `authenticated` only as a notice (`attention`, which does not fail CI without `strict: true`). v1.3.0 reports them as HIGH widenings (`action-required`), so the Action fails:
- a grant on a view whose `security_invoker` was set inside a transaction that a `ROLLBACK` undoes, so the view runs as its owner again;
- `GRANT … ON ALL TABLES IN SCHEMA public` after a view's `ALTER … SET SCHEMA public`: the grant now reaches the view and names it.

Also, a bare-name `ALTER VIEW … SET (security_invoker = true)` no longer counts after a `search_path` change in the same migration file, or while a temporary relation of that name exists, so a later grant on the view is a HIGH widening. In the same situations, a bare-name `REVOKE` on a view keeps the view's grants, marked uncertain, instead of narrowing them.

If you granted access to a view in such a migration, upgrade and run `npx @aegiskit/cli@latest diff --base <ref>` again over the migrations merged since.

PR comment:
- A `GRANT` that also gives `TRUNCATE` or `TRIGGER` now also names the rows it opens to read or write. For a schema-wide `GRANT`, the comment also says when the role held the privilege only on listed columns before. v1.2.0 explained such a `GRANT` only by its `TRUNCATE`/`TRIGGER` risk, so a reader who dropped `TRUNCATE` because of that line could still have opened every column of a table. Severity, exit codes, conclusions and fingerprints are unchanged.
- The first line puts the high-severity count on the verdict that has it, for example `**2 access-widening changes**, **1 requiring review** (1 high)`. Verdicts are unchanged.
- The review item for a new materialized view in `public` no longer points at `security_invoker`. PostgreSQL does not accept it on a materialized view.

Also:
- `rls/table-without-rls` and `rls/anon-table-grant` no longer report a table where PostgreSQL creates none because a view of that name is there. The view rules report the view instead.
- A `search_path` change holds only to the end of its migration file, because the Supabase CLI runs `RESET ALL` before each file.
- A `CREATE OR REPLACE` of a view keeps what schema-wide grants gave it across SQL Aegis cannot read. After SQL that may have dropped the view (a `DROP … CASCADE`, or a `DROP` in a `DO` block), granting it again is a HIGH `requires-review`, not a certain widening.
- A `CREATE MATERIALIZED VIEW IF NOT EXISTS` of a view that is certainly there changes nothing, so what a schema-wide grant gave it before still counts as held.
- The Action's optional Node setup (the `node-version` input) moves from `actions/setup-node` v6.4.0 to v7.2.0, pinned by commit SHA.

Known limit: the two view rules read only `public`. Supabase's lints check every schema the Data API exposes, but `aegis scan` does not report such a view in another exposed schema.

Packages: @aegiskit/cli 0.7.0, @aegiskit/scanner 0.7.0, @aegiskit/policy-diff 0.4.1, @aegiskit/mcp 0.3.2, @aegiskit/dast 0.0.7. Full notes: the package CHANGELOGs.

A clean result means nothing was detected in what Aegis models. It does not say that a migration is safe.

