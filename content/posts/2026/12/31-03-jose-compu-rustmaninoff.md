---
title: Rustmaninoff
date: 2026-12-31 03:06:59 +00:00
tags:
  - jose-compu
  - GitHub Actions
draft: false
repo: https://github.com/jose-compu/rustmaninoff
marketplace: https://github.com/marketplace/actions/rustmaninoff
version: v0.15.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Rustmaninoff is a fast and lightweight security scanner for Terraform, Kubernetes, CloudFormation, and Dockerfiles that leverages Checkov-compatible YAML policies. It provides a small, self-contained binary without the need for Python or policy databases, offering up to 59× faster performance compared to Checkov on synthetic corpora. The action is designed to be used as a CI/CD tool for IaC security checks and can be integrated alongside Trivy for comprehensive vulnerability scanning.
---


Version updated for **https://github.com/jose-compu/rustmaninoff** to version **v0.15.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rustmaninoff) to find the latest changes.

## Action Summary

Rustmaninoff is a fast and lightweight security scanner for Terraform, Kubernetes, CloudFormation, and Dockerfiles that leverages Checkov-compatible YAML policies. It provides a small, self-contained binary without the need for Python or policy databases, offering up to 59× faster performance compared to Checkov on synthetic corpora. The action is designed to be used as a CI/CD tool for IaC security checks and can be integrated alongside Trivy for comprehensive vulnerability scanning.

## What's Changed

## 0.15.0 - 2026-12-30

Output schemas with golden files, plus two new output formats: Markdown and GitLab SAST. Closes ROADMAP milestone 0.14.0 (output schemas, plus two more formats), shipped as 0.15.0 because 0.14.0 was already released.

### Added

- Golden files for CLI text, JSON, SARIF 2.1.0, JUnit, Markdown, and GitLab SAST under `testdata/outputs/golden/`, produced by one fixed scan of `testdata/outputs/` (Terraform, Kubernetes, and a Dockerfile). `crates/cli/tests/outputs_e2e.rs` reruns that scan and fails on any diff. Absolute checkout paths are normalized to `TESTROOT`, the tool version to `VERSION`, and the GitLab SAST scan time is fixed with `SOURCE_DATE_EPOCH`, so the goldens only change when an output format changes. Refresh them on purpose with `UPDATE_GOLDEN=1`.
- [docs/outputs.md](docs/outputs.md): the six formats, their file flags, exit codes `0` / `1` / `2`, severities, and the field list and schema version of JSON, SARIF 2.1.0, and JUnit.
- `--output markdown`: one Markdown document with a summary table and the failed checks grouped by file (one table per file with line, severity, check id, resource, and description), plus parse errors. `--markdown-file PATH` writes it to a file.
- `--output gitlab-sast`: a GitLab SAST security report (schema version `15.2.1`) for the merge request security widget. Each failed check becomes a vulnerability with a stable id, severity mapped to `Low`, `Medium`, `High`, or `Critical`, and `location.file` / `start_line` / `end_line` relative to the scan root. Identifiers use the analyzer type `rustmaninoff_rule`; no CVE identifier is invented. `--gitlab-sast-file PATH` writes it to a file (for example `gl-sast-report.json`).
- Both new formats are documented in `docs/outputs.md` next to the golden files, and are accepted in the `output` key of `.rustmaninoff.yaml` and in the GitHub Action `output` input (see ACTION.md).
- Minor closer: `--output cli,json,sarif,junit,markdown,gitlab-sast` runs in one scan and every golden matches.

Catalog unchanged: **577** misconfiguration checks, plus 9 opt-in secret patterns.


**Full Changelog**: https://github.com/jose-compu/rustmaninoff/compare/v0.14.0...v0.15.0

