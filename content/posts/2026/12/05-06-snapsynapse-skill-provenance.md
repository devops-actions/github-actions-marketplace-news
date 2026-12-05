---
title: Skill Provenance Validate
date: 2026-12-05 06:50:24 +00:00
tags:
  - snapsynapse
  - GitHub Actions
draft: false
repo: https://github.com/snapsynapse/skill-provenance
marketplace: https://github.com/marketplace/actions/skill-provenance-validate
version: v7.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Skill Provenance action checks whether a skill bundle still matches the files recorded in its manifest. It verifies file hashes and names the files that no longer match, helping to detect changes to the skill's content without updating the manifest or version label.
---


Version updated for **https://github.com/snapsynapse/skill-provenance** to version **v7.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skill-provenance-validate) to find the latest changes.

## Action Summary

The Skill Provenance action checks whether a skill bundle still matches the files recorded in its manifest. It verifies file hashes and names the files that no longer match, helping to detect changes to the skill's content without updating the manifest or version label.

## What's Changed

# Skill Provenance 7.2.0

A security release from a 2026-12-03 repository audit. It answers the audit's three High findings.

## A validator now says which validator it is
- Every `validate.sh` report ends with a `Validator` line: the release and the SHA-256 of the script that ran. `validate.sh --version` prints the same without checking a bundle. A report without that line came from a validator older than 7.2.0.
- [`validator-releases.txt`](https://skillprovenance.dev/validator-releases.txt) lists every released validator digest as `current`, `superseded`, or `unsupported`. To authenticate a validator, hash the file and look the digest up.
- SECURITY.md gained "Supported versions" and a "Security fixes by release" table. The README says how to keep each install surface current. The Claude Code plugin is 0.4.0.

## A pass can now mean "approved", not only "self-consistent"
- `validate.sh --approved-manifests=FILE` fails unless FILE, a list of approved manifest digests kept outside the bundle, contains the manifest digest. It is always strict and refuses `--update` and a list inside the bundle.
- The GitHub Action's `approved-manifests` input does the same, and on pull requests reads the list from the base branch, so a pull request cannot approve itself.
- `verify.sh` passes the option through.

## The check can run before a skill loads
- `examples/claude-code/` is a sample Claude Code hook that runs a trusted validator before a skill's instructions load, for both the model's `Skill` tool call and a typed `/name`, and blocks the load unless the skill is on your approved list. It ships with settings samples and its own regression tests. Install it through managed settings to enforce it. Its README gives the setup, the scope, and how it was tested.
- The adversarial agent evals grew to ten cases and were run against a model: `claude-sonnet-5-5` through headless Claude Code passed ten of ten.
- Skill descriptions now trigger on checking a skill someone else published, and `bootstrap` and `close` are limited to bundles you author.

## Validator fixes
- Report text is printable ASCII: any other byte in a path, label, or attestation is escaped, so control sequences, line separators, and bidirectional overrides cannot rewrite a report on a terminal. A non-ASCII file name is shown escaped.
- Files are hashed from standard input, so a bundle at a path containing a backslash verifies.
- A listed file that cannot be read is reported as `INVALID` and the run ends with a verdict.

## How it was tested
- All regression suites on macOS under Bash 5.3 and 3.2 and on Ubuntu 24.04, with shellcheck.
- One independent adversarial pass on the approved-list check and three on the sample hook. Every finding was reproduced, fixed, and given a regression test, and each protection was removed in turn to confirm a test fails.
- The sample hook end to end on Claude Code 2.1.332.

## Upgrading
- Claude Code plugin: `claude plugin marketplace update snapsynapse-skill-provenance`, then `claude plugin update skill-provenance@snapsynapse-skill-provenance`.
- Action: move the reference to `snapsynapse/skill-provenance@v7.2.0`.
- Standalone wrapper: download `verify.sh` from the `v7.2.0` tag and check its digest as the README shows.
- Uploaded skill: replace it with the `skill-provenance.skill` attached here.

Full detail is in `CHANGELOG.md`.

