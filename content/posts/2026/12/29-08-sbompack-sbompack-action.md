---
title: SBOMPack License & CVE Check
date: 2026-12-29 08:30:10 +00:00
tags:
  - sbompack
  - GitHub Actions
draft: false
repo: https://github.com/sbompack/sbompack-action
marketplace: https://github.com/marketplace/actions/sbompack-license-cve-check
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates compliance checks and vulnerability scanning for package dependencies in pull requests. It parses lockfiles, queries public advisories without uploading source code or lockfiles, and provides clear badge compliance status and audit reports through badges and JSON endpoints.
---


Version updated for **https://github.com/sbompack/sbompack-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sbompack-license-cve-check) to find the latest changes.

## Action Summary

This GitHub Action automates compliance checks and vulnerability scanning for package dependencies in pull requests. It parses lockfiles, queries public advisories without uploading source code or lockfiles, and provides clear badge compliance status and audit reports through badges and JSON endpoints.

## What's Changed

### Highlights

- **Local-first, zero lockfile upload**: Parses 8 lockfile formats (`package-lock.json`, `pnpm-lock.yaml`, `yarn.lock`, `requirements.txt`, `poetry.lock`, `go.sum`/`go.mod`, `Cargo.lock`, `pom.xml`) and CycloneDX JSON inside the GitHub Runner on Node 24, querying only public read-only advisories (`api.osv.dev`, `api.deps.dev`, CISA KEV).
- **Shallow-clone PR dependency diff**: Compares base and head lockfiles under default `actions/checkout@v4` (`fetch-depth: 1`), highlighting added/upgraded/removed packages, newly introduced CRITICAL/HIGH/KEV advisories, and newly introduced Strong Copyleft (GPL/AGPL/SSPL) licenses.
- **OpenVEX `devDependencies` auto-mute**: Suppresses test/build-only CVEs by default (`auto-mute-dev-dependencies: true`) to eliminate noise.
- **Least-privilege PR comments & policy gates**: Upserts a single sticky PR comment (degrading gracefully to Job Step Summary on HTTP 403 / fork PRs), defaults to advisory `fail-on: none`, and supports `fail-on-scope: introduced` for incremental adoption.
- **Zero-backend README badges & bilingual reports**: Supports `lang: en | ja`, optional Shields.io Endpoint JSON (`badge-json-path`), and opt-in Continuous Plan 5-in-1 Audit Pack triggering via `api-token`.

See live PR demo: https://github.com/sbompack/sbompack-action-demo/pull/1
Documentation: https://sbompack.com/github-action/
