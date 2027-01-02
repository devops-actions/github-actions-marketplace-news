---
title: "ghas-free-pack"
date: 2027-01-02 00:23:58 +00:00
tags:
  - "Booyaka101"
  - GitHub Actions
draft: false
repo: "https://github.com/Booyaka101/ghas-free-pack"
marketplace: "https://github.com/marketplace/actions/ghas-free-pack"
version: "v1.5.0"
dependentsNumber: "7"
actionType: "Docker"
actionSummary: "This GitHub Action automates the scanning of Shell, Dockerfiles, Terraform HCL, and PHP files for security vulnerabilities using established open-source scanners. It provides a free, unified SARIF report and integrates with GitHub's Code Scanning feature to help developers identify and address potential security issues in their code repositories."
---


Version updated for **https://github.com/Booyaka101/ghas-free-pack** to version **v1.5.0**.

- This action is used across all versions by **7** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ghas-free-pack) to find the latest changes.

## Action Summary

This GitHub Action automates the scanning of Shell, Dockerfiles, Terraform HCL, and PHP files for security vulnerabilities using established open-source scanners. It provides a free, unified SARIF report and integrates with GitHub's Code Scanning feature to help developers identify and address potential security issues in their code repositories.

## What's Changed

## What changed in 1.5.0

- **Inline PR diff annotations (`emit-annotations`, default `'true'`):** `src/comment.js` emits GitHub Actions workflow commands (`::error file=...,line=...,title=...::` and `::warning ...`) before token/API checks so private repos without GHAS still receive inline annotations on PR diffs when SARIF upload returns HTTP 403. Errors emit before warnings, capped at 10 error annotations and 10 warning annotations per step with a single truncation `::notice::`, and `%`, `\r`, `\n` (plus `:` and `,` in property values) are percent-escaped.
- **Incremental PR gating (`changed-files-only`, default `'false'`):** On `pull_request` events, `src/github.js` resolves changed files via `GET /repos/{owner}/{repo}/pulls/{pr}/files?per_page=100` with pagination (using new filenames for renames and skipping removed files), falling back to `git diff --name-only -z --diff-filter=ACMR <base>...HEAD` when offline or when the API is unavailable. Non-PR events log a notice and scan the full repo. Trivy and Psalm keep running at workspace scope for cross-file module and taint accuracy, then `src/sarif.js` filters merged results by normalized `%SRCROOT%` URI before recomputing `counts.json` and exit code. PR comments note the changed-file scope in the header when active.
- **Path exclusions (`exclude-paths`, default `''`):** Comma- or newline-separated repo-relative glob patterns applied during scanner discovery and final SARIF filtering via `src/filters.js`, keeping `.git`, `node_modules`, `vendor`, and `.terraform` pruning intact.
- **Extensionless shebang and OpenTofu discovery:** ShellCheck now scans regular non-binary files up to 2 MB without `.sh`, `.bash`, `.php`, `.tf`, `.tofu`, or `Dockerfile*` extensions whose first line matches a POSIX/Bash shebang. Trivy now scans `*.tofu` alongside `*.tf` under `--misconfig-scanners terraform`.
- **Docs and tests:** Added `test/filters-and-annotations.test.js`, offline discovery/exclusion/fallback checks in `test/image-checks.js`, and `test/pr-diff-check.js` against `test/mock-github.js` (`/pulls/42/files` and HTTP 403 SARIF upload). Updated `README.md` and `CHANGELOG.md` for v1.5.0.

## Upgrading

No workflow changes required. `emit-annotations` defaults to `'true'`, `changed-files-only` defaults to `'false'`, and `exclude-paths` defaults to `''`.

Full changelog: https://github.com/Booyaka101/ghas-free-pack/compare/v1.4.2...v1.5.0

