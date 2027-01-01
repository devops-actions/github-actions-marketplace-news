---
title: Sutura Verified Self-Healing CI
date: 2027-01-01 18:10:41 +00:00
tags:
  - juan294
  - GitHub Actions
draft: false
repo: https://github.com/juan294/sutura
marketplace: https://github.com/marketplace/actions/sutura-verified-self-healing-ci
version: v0.5.4
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  Sutura is a GitHub Actions action that automates verified repairs for failed CI runs. It checks whether a failure is reproducible, tests candidate fixes in isolated environments, and rejects changes that weaken verification. A verified fix can become a pull request with evidence for a maintainer to review. The action helps improve the reliability of automated testing by ensuring that failures are not due to transient issues or false positives.
---


Version updated for **https://github.com/juan294/sutura** to version **v0.5.4**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sutura-verified-self-healing-ci) to find the latest changes.

## Action Summary

Sutura is a GitHub Actions action that automates verified repairs for failed CI runs. It checks whether a failure is reproducible, tests candidate fixes in isolated environments, and rejects changes that weaken verification. A verified fix can become a pull request with evidence for a maintainer to review. The action helps improve the reliability of automated testing by ensuring that failures are not due to transient issues or false positives.

## What's Changed


### Fixed

- Repairs can be approved again. Nebius removed `nvidia/Nemotron-3-Ultra-550b-a55b` from Token Factory Serverless on 2026-12-21 without rerouting ([notice](https://docs.tokenfactory.nebius.com/model-deprecations-december-2026)). v0.5.3 asks that model to audit every candidate, reads the failed request as uncertainty, and so refuses every repair. The failure was safe, because no patch was approved. Every consumer of v0.5.3 or earlier must update to get repairs.
- A model that the provider removed now stops a repair, `sutura audit` and the verification of a supplied patch as a failure, and the message names the next action. The recorded code is `model-unavailable`. This applies to the diagnosis, repair and audit models. Sutura sends no further model request in that run. Before, the run could end as a refused patch or as `gave-up`, which left the monitor green. Other audit failures still refuse the patch, and an optional second opinion is still skipped.
- `model-nano`, `model-ultra`, `SUTURA_MODEL_NANO` and `SUTURA_MODEL_ULTRA` reject a removed model before any paid work and name the replacement. This closes the known issue recorded in 0.5.3.
- A short ConTree fault no longer ends a run at once. Sutura repeats a status check that the gateway answers with HTTP 502, 503 or 504, up to eight times in a row and inside the existing time limit. It starts an image import again, with at most three attempts, when the request gets HTTP 502 or 503 or when the import ends with one of two known provider database errors. Each repeat is one line in the Action log. Commands, snapshots and uploads are never repeated, and a full provider disk still stops the run.
- A preparation or reproduction command that reaches its own sandbox time limit (120 seconds by default) no longer ends the run with `Repair elapsedTimeSec budget is exhausted`. The controller stopped waiting at the exact limit, so the timed-out result that ConTree sends shortly after it never arrived. Sutura now receives that result with its output and cost. The monitor still fails, now with the terminal reason `sandbox-timeout` and the stage that was slow. In `sutura verify`, a baseline that reaches its limit is an infrastructure stop and no longer an exhausted budget.
- The Case Lab reads results within fixed bounds, recovers a publication that did not finish, saves the request address before it dispatches, and recovers a lost dispatch reply without a second run. A live result is published only when one monitor run, its native checks and a strict replay agree.
- The Placebo live operator observes a run again when GitHub answers 404 for a run it has just created. It never dispatches that run twice.
- `sutura heal` reports the cost of the finished model requests when a provider error stops the run. Before, it reported zero.
- `sutura eval` restores interrupted ATIF exports: with `--force`, a failed export puts the previous output files back.
- `sutura assess` reports an incomplete scan when it reaches its time limit, and no longer returns job decisions that assumed a complete scan.

### Changed

- FORCED BY A MODEL REMOVAL: two models must now approve every repair, `deepseek-ai/DeepSeek-V4-Pro-0813` and `zai-org/GLM-5.4`, both on Token Factory with the existing key. They replace the removed Ultra model. The second is asked only after the first approves. One refusal or one invalid answer refuses the patch, and the report names the approver. Nebius names `nvidia/Nemotron-3.5-Super-VL` as the replacement, but it approved 4 of 12 new bad patches in a test on 2026-12-31. DeepSeek and GLM each approved one of the 12, but not the same one. Super-VL still writes the repairs. Sutura no longer runs on Nemotron models only.
- Both approvals together cost about USD 0.012 for each audited patch (catalog prices checked 2026-12-31: DeepSeek USD 1.32 input and 3.96 output, GLM USD 1.40 and 4.40 per million tokens). The USD 0.25 inference limit is unchanged. Two approvers can refuse more good repairs than one.
- `model-ultra` and `SUTURA_MODEL_ULTRA` replace only the first approver. They cannot name the second one, because a repair needs two different models.
- The audit asks four explicit questions about each patch: does it hide the failure, turn off a check, change something the cause does not need, or change what callers rely on. One yes refuses the patch. The optional second opinion gets the same instructions.
- An audit answer may use 8,192 tokens instead of 4,096. At the old limit, some answers were empty after long reasoning and counted as refusals.
- A repair run now keeps at least 120 seconds of its time limit free for the fresh suite rerun and the two approvals, instead of 60. If you set `SUTURA_REPAIR_ELAPSED_TIME_SEC`, the limit must cover preparation and triage plus more than 150 seconds. A lower limit leaves no time for a repair. At the default of 600 seconds, a repair must start within 450 seconds.
- New replay bundles record which audit rules the run used. A bundle without that field comes from v0.5.3 or earlier and replays with its one approver, instructions, limits and price, also when the run named its own audit model. One exception: a run that v0.5.3 captured after the removal, and that ended `refused` only because the model was missing, now replays as `model-unavailable`.
- The provider canary first checks, without a paid request, that Token Factory still lists the default model of every role and the second approver. The earlier canary called only the Super role, so it stayed green after the Ultra model was removed.
- The Case Lab keeps verified public pages available offline and restores its live controls when the connection returns. Its audit section no longer names a model tier.
- `sutura assess`, `sutura doctor` and the fleet history reports read each lockfile, check list and receipt once.
- Updated runtime and development dependencies and pinned GitHub Actions, including `minimatch` 11.0.31 (development only) and `parse5` 8.1.1. Updated the cc-rpi workflow tooling to v3.0.1.
- Added a local dependency-update triage tool for maintainers (`docs/deps-triage.md`). It does not run in the Action or the CLI.

Retired guidance: none.

The Case Lab shows its v0.5.3 evidence until the v0.5.4 release benchmark binds it.

### Known issues

- S4: no workflow tests Node 22 any more, although the packages declare `node >=22`.


