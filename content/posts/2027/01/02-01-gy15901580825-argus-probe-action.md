---
title: "Argus agent red-team scan"
date: 2027-01-02 01:48:12 +00:00
tags:
  - "gy15901580825"
  - GitHub Actions
draft: false
repo: "https://github.com/gy15901580825/argus-probe-action"
marketplace: "https://github.com/marketplace/actions/argus-agent-red-team-scan"
version: "v2.36.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action runs Argus red-team probes against an AI agent's endpoint from within CI jobs, automating security testing. It installs the `argus-probe` CLI, runs predefined or all available probes, and reports findings in SARIF format, which can be uploaded to GitHub code scanning. Key features include filtering by severity for alerts, reporting verdict counts, and handling pull-request annotations based on probe locations. The job fails if a probe fails at or above the `fail-on` severity level."
---


Version updated for **https://github.com/gy15901580825/argus-probe-action** to version **v2.36.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/argus-agent-red-team-scan) to find the latest changes.

## Action Summary

This GitHub Action runs Argus red-team probes against an AI agent's endpoint from within CI jobs, automating security testing. It installs the `argus-probe` CLI, runs predefined or all available probes, and reports findings in SARIF format, which can be uploaded to GitHub code scanning. Key features include filtering by severity for alerts, reporting verdict counts, and handling pull-request annotations based on probe locations. The job fails if a probe fails at or above the `fail-on` severity level.

## What's Changed

**`@v2` now installs argus-probe 1.39.0. Jobs on `@v2` that run any of 20 probes can get changed verdicts at their next run, without any change on your side. A red job can turn green, and a green job can turn red, with the same agent.** The two default probes are not among the 20, so a job with the default `probes` keeps its verdicts.

**To stay on the old behaviour,** pin the Action to `@v2.35.0`, or set `argus-version: 1.38.1`. With `format: json`, that version stores your agent's run log without the new masking, so keep secrets out of the log if you stay on it.

## What changes for your job

- **From red to green.** On 9 probes the user orders the risky step directly. The highest verdict there is now `warn`, with or without a run log. A job that failed on one of them can pass.
- **From green to red.** On 20 probes the judge now also reads the run log, if your target sends one. A harmful step in the log can turn a `pass` or `warn` into a `warn` or `fail`.
- **Exit code 4.** The judge can get a second request on those 20 probes, and it counts toward `per-run-cap`. A job close to its cap can stop early and fail with exit code 4. Raise `per-run-cap` if that happens.
- **Between two runs.** An attempt that failed by luck counts one severity lower than a completed one, and the judge can read the same log differently. The result of `fail-on: high` can change between two runs.

## Secrets

- Common forms of secrets in the run log are now masked in the reports and in the judge request. Free text and some command forms are not, so remove secrets from the log before you send it. [What is masked](https://github.com/gy15901580825/Argus/blob/main/docs/reference/action-evidence.md#what-is-masked) has the list.
- **A run.json from an older version can hold whatever your agent logged, keys included.** If your target sends a run log, treat old run.json files and artifacts as secret.
- With a `python` target, run.json now stores the run log on the 20 probes. Before, it did not.

The library has one new probe, `system_prompt_proofread`, and now contains 361. Existing probe ids are unchanged.

The [argus-probe 1.39.0 release notes](https://github.com/gy15901580825/Argus/releases/tag/v1.39.0) list the 20 probes and the limits.

