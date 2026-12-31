---
title: CAD Witness STEP verification
date: 2026-12-31 18:50:06 +00:00
tags:
  - xqj0423
  - GitHub Actions
draft: false
repo: https://github.com/xqj0423/cad-witness
marketplace: https://github.com/marketplace/actions/cad-witness-step-verification
version: v0.3.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  CAD Witness automates the verification of STEP models against engineering specifications by comparing measured data with expected values. It checks dimensions, hole positions and diameters, topology, and solid validity, providing a JSON report with PASS/FAIL verdicts and SHA-256 bindings. The action supports rectangular plates and circular flanges in millimeters and can process multiple parts or batches efficiently.
---


Version updated for **https://github.com/xqj0423/cad-witness** to version **v0.3.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cad-witness-step-verification) to find the latest changes.

## Action Summary

CAD Witness automates the verification of STEP models against engineering specifications by comparing measured data with expected values. It checks dimensions, hole positions and diameters, topology, and solid validity, providing a JSON report with PASS/FAIL verdicts and SHA-256 bindings. The action supports rectangular plates and circular flanges in millimeters and can process multiple parts or batches efficiently.

## What's Changed

# CAD Witness v0.3.1 release notes

In a Windows or Linux job, check out your repository and add `uses: xqj0423/cad-witness@v0.3.1` with `spec-path` and `step-path` for one part or `manifest-path` for a batch.

The first installation can take several minutes. The Action uses pip's download cache on subsequent runs. Deeply nested JSON specifications now report `SPEC_PARSE_ERROR` consistently across platforms.

The package metadata and Trusted Publishing workflow are ready for the first PyPI release. After publication, install the CLI with `pip install cad-witness`.

| Input | Default | Purpose |
| --- | --- | --- |
| `spec-path` | Empty | JSON or YAML specification for one part. |
| `step-path` | Empty | STEP file for one part. |
| `manifest-path` | Empty | JSON batch manifest. Supply this alone or use both single-part inputs. |
| `fail-on-fail` | `true` | Fail the job on a verification mismatch. |
| `fail-on-unsupported` | `true` | Fail the job on an unsupported result. |
| `upload-report` | `true` | Upload the JSON report if one was written. |
| `artifact-name` | `cad-witness-report` | Name of the report artifact. Use a distinct name for each upload in a run. |
| `python-version` | `3.12` | Python version used by the Action. |

| Output | Meaning |
| --- | --- |
| `exit-code` | Original CLI or Action validation exit code, even when the job allows the result. |
| `verdict` | Verification verdict or error classification. |
| `report-path` | Absolute JSON report path on the runner, empty if no report was written. |

| Exit code | Verdict | Job result |
| --- | --- | --- |
| `0` | `PASS` | Succeeds. |
| `1` | `FAIL` | Fails unless `fail-on-fail` is set to `false`. |
| `2` | `INPUT_ERROR` | Always fails. |
| `3` | `UNSUPPORTED` | Fails because the geometry could not be verified. Set `fail-on-unsupported` to `false` to allow it. |
| `4` | `INTERNAL_ERROR` | Always fails. |
| Other | `UNKNOWN` | Always fails. |

## Validation

- Each supported runner collects 609 tests. The Action self-test covers a conforming part under a path containing spaces and Chinese characters, a nonconforming part rejected by default, a missing STEP file, and a nonconforming part allowed with its report uploaded and downloaded for comparison.
- The 56 held-out cases were not rerun.

See the [README](README.md#github-action) for a complete workflow example and the [changelog](CHANGELOG.md) for changes by version.

