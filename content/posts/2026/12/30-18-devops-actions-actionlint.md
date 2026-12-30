---
title: Lint GitHub Actions workflows
date: 2026-12-30 18:16:34 +00:00
tags:
  - devops-actions
  - GitHub Actions
draft: false
repo: https://github.com/devops-actions/actionlint
marketplace: https://github.com/marketplace/actions/lint-github-actions-workflows
version: v3.0.0
dependentsNumber: "426"
actionType: Composite
actionSummary: |
  The GitHub Action `devops-actions/actionlint` is a wrapper around the jdx/arbitre linter that checks GitHub Actions workflows for errors like typos, unused outputs, and incorrect permissions. It automatically updates to the latest version with checksum verification and supports newer GitHub Actions features. The action runs on various runners and provides detailed error reports in the logs, helping developers maintain clean and secure workflow configurations.
---


Version updated for **https://github.com/devops-actions/actionlint** to version **v3.0.0**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **426** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lint-github-actions-workflows) to find the latest changes.

## Action Summary

The GitHub Action `devops-actions/actionlint` is a wrapper around the jdx/arbitre linter that checks GitHub Actions workflows for errors like typos, unused outputs, and incorrect permissions. It automatically updates to the latest version with checksum verification and supports newer GitHub Actions features. The action runs on various runners and provides detailed error reports in the logs, helping developers maintain clean and secure workflow configurations.

## What's Changed

**Most users don't need to change anything.** The linter behind this action, jactionlint, was renamed to [arbitre](https://github.com/jdx/arbitre), and this release moves from jactionlint 2.6.0 to arbitre 3.2.0. The inputs, outputs, rule IDs and the fields in the results file stay the same.

This is a major version because two old names are no longer read. If you use one of them, your workflow can start to fail after the upgrade.

## ⚠️ Check this before you upgrade

| If you use | Do this | If you don't |
|---|---|---|
| `.github/jactionlint-baseline.json` | Rename it to `.github/arbitre-baseline.json` | The findings it was hiding are reported again |
| `JACTIONLINT_*` environment variables | Rename them to `ARBITRE_*` | The settings are ignored |
| `.github/jactionlint.yaml` | Rename it to `.github/arbitre.yaml` | It still works, with a deprecation warning |
| `# jactionlint ignore=` comments | Change them to `# arbitre ignore=` | They still work, with a deprecation warning |

An existing `.github/actionlint.yaml` config file keeps working. The [arbitre migration guide](https://arbitre.jdx.dev/v3-migration) has the full list.

## Changes in the lint results

**You can get new findings for:**
- `needs` and `vars` in composite actions, in places where the runner doesn't support them. The runner already fails on these, so they are real errors.
- `actions/checkout` v6 and later without `persist-credentials` set. Only with `profile: pedantic`.
- Required checks that are always skipped by the `if:` of their job. Only with `profile: pedantic` and `required-checks` in your config file.

**These false positives are gone:**
- "No context is available here" on expressions under `with:` and `secrets:` when calling a reusable workflow.
- `input "args" is not defined in action` (or `entrypoint`) on Docker actions.

**Also different:** the `doc_url` links in the results file now point to `arbitre.jdx.dev`.

## Changes in this action

- The workflow that keeps the linter up to date works again. It stopped when the project was renamed, and now follows a rename as long as the owner stays the same.
- The README has a new [Coming from v2](https://github.com/devops-actions/actionlint/blob/v3.0.0/README.md#coming-from-v2) section.

## Upgrade

```yaml
- uses: devops-actions/actionlint@cfc2958b542af5f77026aa4d70c3ff259041d9c0 # v3.0.0
```

## Verifying this release
Every file attached to this release has a [build provenance attestation](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations), and the source archive and action files have an SBOM attestation (SPDX and CycloneDX SBOMs are attached). Verify a file with:

```shell
gh attestation verify <file> --repo devops-actions/actionlint --signer-workflow devops-actions/.github/.github/workflows/rw-release-attestation.yml
```


<!-- Release notes generated using configuration in .github/release.yml at v3.0.0 -->

## All pull requests
### Dependency updates (GitHub Actions)
* chore(deps): bump step-security/harden-runner from 2.23.0 to 2.24.0 in the github-actions group by @dependabot[bot] in https://github.com/devops-actions/actionlint/pull/237
* chore(deps): bump step-security/harden-runner from 2.24.0 to 2.24.1 in the github-actions group by @dependabot[bot] in https://github.com/devops-actions/actionlint/pull/240
### Other Changes
* fix: grant secure-inputs workflow the permissions it requests by @rajbos in https://github.com/devops-actions/actionlint/pull/232
* ci: pin devops-actions/.github reusable workflows to v1.2.0 by @rajbos in https://github.com/devops-actions/actionlint/pull/233
* deps: pin devops-actions/.github workflows to v1.3.0 by @rajbos in https://github.com/devops-actions/actionlint/pull/234
* Update actionlint version to 2.7.0 by @github-actions[bot] in https://github.com/devops-actions/actionlint/pull/235
* Update actionlint version to 2.7.1 by @github-actions[bot] in https://github.com/devops-actions/actionlint/pull/238
* ci: lock workflow actions with actions.lock by @rajbos in https://github.com/devops-actions/actionlint/pull/239
* feat!: move to arbitre 3.2.0 (renamed from jactionlint) and fix the updater by @rajbos in https://github.com/devops-actions/actionlint/pull/241


**Full Changelog**: https://github.com/devops-actions/actionlint/compare/v2.0.1...v3.0.0
