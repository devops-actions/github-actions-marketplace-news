---
title: "Supabase Migration Guard"
date: 2027-01-02 00:04:35 +00:00
tags:
  - "zalomiki"
  - GitHub Actions
draft: false
repo: "https://github.com/zalomiki/supabase-migration-guard"
marketplace: "https://github.com/marketplace/actions/supabase-migration-guard"
version: "v0.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The Migration Guard GitHub Action checks Supabase migrations to ensure they do not rewrite history by comparing proposed changes to a Git baseline. It verifies that migration files are correctly named, have unique timestamps, contain executable SQL, and do not delete existing files or rename them. The action is useful for maintaining a clean migration history before merging pull requests into a project."
---


Version updated for **https://github.com/zalomiki/supabase-migration-guard** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/supabase-migration-guard) to find the latest changes.

## Action Summary

The Migration Guard GitHub Action checks Supabase migrations to ensure they do not rewrite history by comparing proposed changes to a Git baseline. It verifies that migration files are correctly named, have unique timestamps, contain executable SQL, and do not delete existing files or rename them. The action is useful for maintaining a clean migration history before merging pull requests into a project.

## What's Changed

## Migration Guard v0.1.0

The first public release of a zero-dependency CLI and GitHub Action for protecting Supabase migration history before deployment.

### Features
- Detect duplicate migration timestamps and invalid calendar dates.
- Flag empty SQL files and unsupported directory entries.
- Compare SHA-256 file digests against a trusted Git baseline to detect modified, deleted, renamed and backdated migrations.
- Human-readable and JSON output with predictable CI exit codes.
- No database connection, credentials, or SQL execution.

### Quick start
```sh
node bin/migration-guard.mjs --dir examples/migrations
```

### Verified
18 automated tests pass on Linux (Node.js 20, 22, 24) and macOS (Node.js 24). The CLI, package archive and GitHub Action have been checked.

Licensed under MIT. Feedback and contributions are welcome!
