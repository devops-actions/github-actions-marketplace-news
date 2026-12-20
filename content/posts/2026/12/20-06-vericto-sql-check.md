---
title: Vericto SQL Check
date: 2026-12-20 06:43:43 +00:00
tags:
  - vericto
  - GitHub Actions
draft: false
repo: https://github.com/vericto/sql-check
marketplace: https://github.com/marketplace/actions/vericto-sql-check
version: v1.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Vericto SQL Check GitHub Action automates the detection of destructive SQL in pull requests by checking only the `.sql` files that have been modified. It provides offline and online modes, allowing users to scan SQL without an account or use a Vericto workspace API key respectively. The action helps identify and flag potentially risky SQL statements such as `DELETE` without a `WHERE` clause and schema changes like `DROP TABLE`. Additionally, it uploads the findings to Code Scanning for further analysis if needed.
---


Version updated for **https://github.com/vericto/sql-check** to version **v1.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vericto-sql-check) to find the latest changes.

## Action Summary

The Vericto SQL Check GitHub Action automates the detection of destructive SQL in pull requests by checking only the `.sql` files that have been modified. It provides offline and online modes, allowing users to scan SQL without an account or use a Vericto workspace API key respectively. The action helps identify and flag potentially risky SQL statements such as `DELETE` without a `WHERE` clause and schema changes like `DROP TABLE`. Additionally, it uploads the findings to Code Scanning for further analysis if needed.

## What's Changed


**The default CLI moves to 2.4.2, so the build attestation of the downloaded
CLI is confirmed instead of only warned about.** `uses: vericto/sql-check@v1`
moves to 1.5.0. Inputs, outputs and exit codes are unchanged, and online checks
are unchanged: they use your workspace's rules on the server's engine, as
always. **Offline verdicts can change** (see "Upgrade notes"). Workflows that
pin `cli-version` keep the version they pin. The rest of the release repairs
the pull request checks: the `CLA` check could leave a pull request waiting
forever, and the documentation and the provenance check still named the
repositories' former paths.

### Upgrade notes

- **Offline verdicts can change.** The default CLI moves from 2.0.0 (engine
  5.0.0) to 2.4.2 (engine 5.1.0). CLI 2.3.0 is where that lands, and it caps
  schema DDL differently, so an offline run (`offline: true`, or no credential
  with `offline: auto`) can now fail with exit 1 on SQL it passed before.
  Nothing that 2.0.0 blocked passes now. From the
  [CLI 2.3.0 behaviour changes](https://github.com/vericto/cli/blob/main/CHANGELOG.md#230---2026-11-15),
  for the files this action checks:
  - **Schema DDL outside a migration file blocks.** The cap that reported
    `DROP TABLE`, `ALTER TABLE … DROP COLUMN / RENAME / DROP CONSTRAINT /
    ALTER TYPE`, `DISABLE TRIGGER` / RLS, `DROP INDEX` without `IF EXISTS`,
    Snowflake `CREATE OR REPLACE` and retention changes, and the SQLite safety
    pragmas as FLAGGED now applies to migration files only. Any other `.sql`
    file the `files` or `changed` selection picks up — a schema snapshot, a
    view definition, an ad-hoc script — is checked like SQL that runs against
    the database, where those rules block.
  - **`TRUNCATE`, `DROP SCHEMA` and `DROP DATABASE` block everywhere**,
    migration files included (engine 5.1.0 no longer lets the cap soften
    VERICTO-011 / 012, and VERICTO-012 now also covers `DROP DATABASE`).
  - **A `WHERE` that keeps every row of its own table blocks** like no `WHERE`
    (VERICTO-003 / 030 / 042): `id IN (SELECT id FROM users)` on `users`,
    `= ANY (…)`, `EXISTS (SELECT 1 FROM users)`,
    `x IS NULL OR x IS NOT NULL`.
  - **SQL Server `DELETE TOP (n)` is evaluated** instead of being a parse
    error: `DELETE TOP (10) FROM t` without `WHERE` blocks (VERICTO-001).
- **What counts as a migration file**, and so keeps the cap: one of its
  directories is `migrations`, `migration` or `migrate` (any case), its name
  is a Flyway (`V2__x.sql`, `U2__x.sql`, `B1__x.sql`, `R__x.sql`) or
  golang-migrate (`1_x.up.sql`, `1_x.down.sql`) name, or it is under a path
  listed in the new `.vericto.toml` key **`migration_paths`** (relative to the
  repository root), for example `migration_paths = ["drizzle", "sql/changes"]`.
  A failure on a schema DDL rule outside a migration adds a `note:` line that
  says how a migration is recognised.
- **To see what moves before it fails a run**, pin `cli-version: "2.0.0"` for
  one more release, or run `vericto check --offline --monitor` over the same
  selection locally. A statement that is meant to run can be allowed with an
  inline `-- vericto:ignore[RULE] reason`, a baseline, `fail_on` in
  `.vericto.toml`, or, online, in the workspace's rules.
- The number of standard rules (42) and their default severities are
  unchanged, and offline reports and the job summary's `Mode` row name engine
  `5.1.0` and `ruleset_version` `standard@engine-5.1.0` (was `5.0.0` and
  `standard@engine-5.0.0`).

### Changed

- **The default `cli-version` moves to 2.4.2, so the build attestation is
  actually confirmed.** The provenance check was repaired to ask about
  `vericto/cli`, but 2.4.2 is the first default that can satisfy it. CLI releases
  have carried attestations since v1.5.1; the ones from before the repository was
  renamed are indexed under the account that signed them, so
  `gh attestation verify --repo vericto/cli` fails on the 2.0.0 asset and
  succeeds on 2.4.1 and later. Pinning an older `cli-version` still works and
  still falls back to a warning, since the SHA-256 gate is the hard one.
  Verified on 2.4.2: offline mode reports the same 42 standard rules at their
  default severities (engine 5.1.0), and `vericto --version` prints `vericto
  2.4.2`. Workflows that pin `cli-version` keep the version they pin; inputs,
  outputs and exit codes are unchanged.

### Fixed

- **The CLA check can no longer leave a pull request waiting forever.** Since
  2026-12-02 GitHub blocks `pull_request_target` by default in public
  repositories, so the CLA run ended in `startup_failure`: no jobs, no logs,
  and a required check that never reports does not fail a pull request, it
  stalls it. `recheck` could not clear it either, because it only re-ran runs
  whose conclusion was `failure`. The `recheck` path now publishes the `CLA`
  commit status itself and re-runs `startup_failure`, `cancelled` and
  `timed_out` runs as well.
- Documentation links that pointed at the repository's former names:
  `vericto/check-sql` is now `vericto/sql-check` and the CLI is
  `vericto/cli`, not `vericto/vericto-cli`. Every `uses:` line, issue
  template, `SECURITY.md` link, `NOTICE` and the CLA privacy notice name the
  current paths. GitHub redirects the old ones, so nothing was broken, but a
  `uses:` line a reader copies should name the repository that serves it. The
  wrong-verdict and engine-security links also pointed at
  `vericto/vericto-engine` instead of `vericto/engine`.
- **The build attestation of the downloaded CLI is verified again.**
  `scripts/install.sh` asked `gh attestation verify --repo vericto/vericto-cli`,
  but the CLI repository is `vericto/cli` and a Sigstore certificate names the
  repository it was built from, so the check could only fail. It is advisory
  (the SHA-256 gate is the hard one), so every run logged a warning instead of
  confirming provenance. The download URL was unaffected: GitHub redirects the
  former name. `scripts/install.sh`, its tests and the `cli-version`
  description now name `vericto/cli`.
- `release.yml`'s comment and the `cli-version` input description still named
  `vericto/check-sql` and `vericto/vericto-cli`.
- `.github/CODEOWNERS` listed `@vericto`, the organisation rather than an
  account that can own code. GitHub reported it as an unknown owner and ignored
  the line, so no review was ever requested; it now lists the maintainer
  accounts.
- The CLA check exempts `vericto-admin` as well. It is a maintainer account
  that has authored merged commits here, and without the exemption its own
  pull requests would have been asked to sign the CLA.
- **The CLA workflow creates its signatures branch instead of assuming it.**
  `cla-signatures` did not exist. Reading signatures tolerated that (a 404
  means nobody has signed), but writing one did not, so the first outside
  contributor to sign would have thrown and failed the required `CLA` check
  with no way to recover. The branch is now created on demand as an orphan
  commit, which also self-heals if it is ever deleted.

### Added

- `startup-failure-guard.yml`: a daily job that fails when any workflow run in
  this repository ended in `startup_failure`, so a trigger the organisation's
  Actions event policy does not allow is noticed the next day instead of after
  days of silently blocked pull requests.


