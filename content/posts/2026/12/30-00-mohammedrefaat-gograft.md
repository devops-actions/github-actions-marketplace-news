---
title: gograft Quality Gate
date: 2026-12-30 00:40:55 +00:00
tags:
  - mohammedrefaat
  - GitHub Actions
draft: false
repo: https://github.com/mohammedrefaat/gograft
marketplace: https://github.com/marketplace/actions/gograft-quality-gate
version: v0.2.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  gograft is an AI-driven framework that helps modernize legacy applications by translating them into Go, ensuring a smooth and measurable migration process. It records application behavior in various languages, verifies the Go implementation through behavioral replay and differential testing, and controls production cutovers incrementally. Engineers or AI agents implement the Go code, while gograft ensures the migration is measurable and verifiable.
---


Version updated for **https://github.com/mohammedrefaat/gograft** to version **v0.2.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gograft-quality-gate) to find the latest changes.

## Action Summary

gograft is an AI-driven framework that helps modernize legacy applications by translating them into Go, ensuring a smooth and measurable migration process. It records application behavior in various languages, verifies the Go implementation through behavioral replay and differential testing, and controls production cutovers incrementally. Engineers or AI agents implement the Go code, while gograft ensures the migration is measurable and verifiable.

## What's Changed

## Changelog
* 93e131100f0821e1487fd9906343048dbb63d7c2 ci: add GitHub Actions workflow for testing, linting, and security scans
* d13f9f29eefc16074591117ff94af346f3e26f45 docs(adr): add ADR-010 and amend ADR-009 for v0.2.2
* 8bb9690fd8d38f20452d255fbdcb68a3935cf2d1 docs(adr): add ADR-011 original runner and storage contract
* 6baa9aa7fe5b0695300cde8188dc2b2d6e6b9146 docs(audit): add P1.9 plant-a-fault audit (48 findings)
* 1d73ab8cb7c66171803ab217c9943accbda7ea99 docs(release): prepare v0.2.2 changelog and truthful verification docs
* b9c6c6268f89aa16d5eee4a33e14ffd4cc811670 docs(release): sync P1.7 status and 33 CLI command count in templates
* 8e09235f785f24ceecf334123b1cbde54deff5b0 docs(release): update all docs and metadata for v0.2.2
* 178ef091c7c9d86d35a6a674a10f10ec450cfc45 feat(bench): benchmark all cases on both original and Go targets (P1.2)
* 35aa3a8c2e9c6e5da8ec7443a133403bf0c9bca7 feat(evidence): bump profile_version to 1.2.0 for replay and full
* 4dcdc67160f69035b18ea21936a83469f579073d feat(fuzz): implement real differential fuzzing and redacted promotion (P1.3)
* e43167389d37ddc269925574de615e53d974675d feat(hotpath): reconnect gograft go to real diff, fuzz, bench, and gate (P1.7)
* 40ec7de019e8b7fd174aa7b19c325e8ce10584dc feat(origrunner): add OriginalSpec, units v2 schema, and original runner (P1.1 / ADR-011)
* 0ba552155d184c2a670f749a6a8e80dbb23a6726 feat(profile): implement real cProfile, node --cpu-prof, and go pprof profiling (P1.8)
* 93c8f0a47ccc466d708c0a5a83314ce29ca2bd83 feat: add CI workflow configuration and Linux sandbox implementation
* 2cd29bab9bface79c36ff7d37a21c1c3fe9f4c12 feat: add CI workflow, parity docs, and profile execution logic
* 3354000eaa872de9a528d5d44d2fd1613a252c8c feat: implement linux sandbox execution with namespace and bubblewrap support
* 9ea10eb5c5d6875f332be5f936c3c6744b7a18a2 fix(adapters): fail closed on unconfigured record/replay and fix CLI sandbox bypass (A-03..A-06)
* f969cf7f6d172eb1df87fbb446e6a1a5050c7749 fix(approve): enforce current-profile evidence and commit match (P1.6)
* e7f1959fbd56fd3f2cf7a947b1e0b3e11be9eb9e fix(bench,profile): remove invented timings and placeholder candidates
* 957df58b2a95b0fed6cae959cd0c8cab817cdffb fix(companion,mcp): remove fabricated metrics and read real shadow logs (A-01, A-02, A-10)
* 69d4bde419865474c979a1f804105d103f29b9a2 fix(fuzz,diff): fail closed on missing targets, errors, and zero cases
* d5af0e3d17e7bb0aa95484e897b03d3773fdb5d8 fix(gate,verify): enforce clean working tree and real HEAD SHA (F9)
* 00f96003c524bf7134e67879206b3719607774d1 fix(hotpath): fail closed in gograft go and MCP hotpath (F2)
* dd03609b12ef2fa2df34b50c2f7de4fc979fad00 fix(lift): require replay runner and re-verify in isolated copy (F8)
* f7dbc1ee7de77eb9022574643c9ab9b34bf08966 fix(p0): wire cross-task integration fixes and fail-closed redaction
* 2cdcdf1155b7d5c44d2828a62508bde6649ae0e5 fix(profile): fix staticcheck and log sandbox mode
* 5bbff187461516ffa8621a8a0c6ab99022b722ed fix(redactor): close audit gaps A-07, A-08, A-09 and bracketed log prefix
* afd8a9f5c25132435da19156faae03760090d1b6 fix(redactor): fail-closed report and output redaction (P0.4, F3)
* c6af4434e1c3fdc12f4661adc8fa5ca84930dec5 fix(replay): select default comparison mode from case shape and enforce CLI exit codes
* 27eed8670c8b46b66ffb1bc94d8cfd6e245a5924 fix(security): block state traversal, add E2E
* 8c8d14f899a783e6d4323dc6cf1bd1c0bc1cacfb fix(security,cli): harden state paths, enforce JSON-RPC 2.0, isolate sandbox warnings, and unify usage exit codes
* 68ae5fe72ea249ce996d00a250c2e449befab355 fix(w1): wire lift replay targets, gate SHA check, and approve gitutil
* 84af0f9e6642113db3f9e5682cd28efe8f61eb55 fix: harden profile output reads and diff counters
* 69b3e5f8c2e987153b1a69611cdbc8a1e0f3a72b fix: sandbox profiling and fix AllowNetwork wiring
* d52f13405831e8d877d26c555f2d810b27c46902 merge: ADR-010 and amended ADR-009 (swarm-adr)
* 515a6f5aa4df5506d541be4c7d6480a96766d592 merge: ADR-011 original runner storage
* d021843551570fcbe65039a964546f93da41dadd merge: P0.1 case-shape comparison defaults (swarm-p0-compare)
* d8b614327cbdf5a6708bf5ff7b7cbe5c3dacd244 merge: P0.2 profile_version 1.2.0 evidence invalidation (swarm-p0-evidence)
* 7e6308144d37ad44b7847ea2dca1d660f792fa1b merge: P0.3 fail-closed hotpath (swarm-p0-hotpath)
* 4508a74e8103e2a996ce140a174d8faa073a1ca7 merge: P0.4 fail-closed redaction writer (swarm-p0-redaction)
* e8785376c8e86261d3ec4d10a5b8d70a067d5a06 merge: P0.5 fail-closed fuzz and diff (swarm-p0-fuzz-diff)
* 3c167fe8f2a084b2017bcb305e25bbf5d8e437b0 merge: P0.6 remove invented bench/profile numbers (swarm-p0-bench-profile)
* ed8f2539ddf1daf576120d0888fcff0417255f3d merge: P0.7 v0.2.2 release docs and changelog
* f64262bb9f8812661e23fd2c4b5b4479e3a4267a merge: P1.1 origrunner and v2 OriginalSpec
* da8a3dbc02d80cd1d4074d8e4f4cba23718f8c2b merge: P1.2 real dual-side bench
* dfc95fac7baa76f83b362dd1cd00906e2dfede05 merge: P1.3 real differential fuzz and redacted promotion
* 0f6d683185da4e00ec62c2c9fe7d85d3dbe6a050 merge: P1.4 lift replay runner re-verification (F8)
* 48b261bfedaa8282082895964332b539e902009d merge: P1.5 clean-tree and real HEAD SHA checks (F9)
* 2c96ec58270c1c7b75a7068c623b789de17867c8 merge: P1.6 approve evidence enforcement
* b37d409863bb39d095478c5bd4a17d8027b76fd7 merge: P1.7 reconnect gograft go to real diff/fuzz/bench/gate
* 196f6cab1f47f755b2fb1dd4c131094d4a5beb56 merge: P1.8 real Python/Node/Go profiling
* 99efdacef492fe4dcd9b4b5d6f828126aab3920f merge: P1.9 read-only audit report
* 715679d2c6cee13edf7f54317063a55f5b5a6603 merge: audit fixes A-01, A-02, and A-10 (companion/shadow_status)
* 1ce9ceda59c8b4514a9e5e9d5c342bd589b6ef34 merge: audit fixes A-03..A-06 and BestEffortWarning strip
* 1a145a0a2aa17cb8a6762bea0292e65f7e0e4446 merge: audit fixes A-07..A-09, A-12, and bracketed log prefix
* 073d18a583fc469e8779e974a0f1efa9337fbbb3 merge: update all docs and metadata for v0.2.2
* 8467d55d1e7d60ee243283d9532a71aaf8e6d8da test(companion): assert fail-closed Refresh and truthful Report
* 7a353a346e03fdfed41b7fd60b4fb3d09de18ced test(e2e): add functional and security E2E suite across all 5 areas


