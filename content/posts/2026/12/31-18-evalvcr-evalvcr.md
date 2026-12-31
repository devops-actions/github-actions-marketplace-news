---
title: evalvcr Agent & MCP Eval
date: 2026-12-31 18:01:16 +00:00
tags:
  - evalvcr
  - GitHub Actions
draft: false
repo: https://github.com/evalvcr/evalvcr
marketplace: https://github.com/marketplace/actions/evalvcr-agent-mcp-eval
version: v0.7.0
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  The evalvcr GitHub Action is designed to automate the local-first AI-agent & MCP evaluation and deterministic VCR cassette testing suite by recording, scrubbing, replaying, and verifying interactions. It eliminates flaky CI tests, reduces costs, and enhances security by ensuring consistent and reproducible behavior across different environments and tools.
---


Version updated for **https://github.com/evalvcr/evalvcr** to version **v0.7.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/evalvcr-agent-mcp-eval) to find the latest changes.

## Action Summary

The evalvcr GitHub Action is designed to automate the local-first AI-agent & MCP evaluation and deterministic VCR cassette testing suite by recording, scrubbing, replaying, and verifying interactions. It eliminates flaky CI tests, reduces costs, and enhances security by ensuring consistent and reproducible behavior across different environments and tools.

## What's Changed

## What's Changed
* docs(examples): replay a multi-agent handoff offline with pytest by @osirisnasbre in https://github.com/evalvcr/evalvcr/pull/173
* test(interop): cover Streamable HTTP MCP session resumption in TypeScript and Python by @osirisnasbre in https://github.com/evalvcr/evalvcr/pull/174
* feat(scorers): flag forbidden tool calls in TypeScript and Python by @osirisnasbre in https://github.com/evalvcr/evalvcr/pull/175
* feat(core): publish Draft 2020-12 schemas for Cassette v1 and Report v1 by @osirisnasbre in https://github.com/evalvcr/evalvcr/pull/176
* feat(python): match compact cassette diff output across CLI formats by @osirisnasbre in https://github.com/evalvcr/evalvcr/pull/177
* feat(python): add zero-dependency evalvcr mcp stdio server parity by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/184
* feat(playground): upgrade Playground v2 with volatile normalizer sandbox, closest-candidate diff, MCP/multi-agent presets, and client-side schema/policy inspector by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/185
* fix(action,docs): harden GitHub Action security, threshold enforcement, summary caps, and sync v0.6.0/v0.7.0 docs by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/186
* fix(playground): resolve scrubber depth/ReDoS bypasses, input erasure, TS snippet compile errors, prototype collisions, and WCAG contrast by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/187
* fix(core,scorers,python): comprehensive security, cross-runtime parity, SDK typing, and Windows hardening sweep by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/188
* feat(core,python): deterministic fault-injection and chaos replay engine (#178) by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/189
* feat(mcp): add glama.json, Dockerfile.mcp, TDQS tool descriptions, and M8ven verified badge by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/190
* docs: add TensorBlock MCP Index badge by @wilsonccccc in https://github.com/evalvcr/evalvcr/pull/191
* chore(quality): resolve all 8 SonarCloud code smells and add Glama Score badge by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/192
* feat(security,mcp,python,playground): cross-runtime hardening, MCP static dispatch, privacy policy, and diff/scorer parity by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/193
* chore(deps): bump node from `2dcba0c` to `83d923b` by @dependabot[bot] in https://github.com/evalvcr/evalvcr/pull/194
* chore(deps): bump the codeql-action group with 3 updates by @dependabot[bot] in https://github.com/evalvcr/evalvcr/pull/195
* chore(deps): bump sigstore/cosign-installer from 4.1.2 to 4.1.4 by @dependabot[bot] in https://github.com/evalvcr/evalvcr/pull/196
* fix(vcr): record-time scrub collision detection, fallback tracking, and assurance boundary docs by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/198
* docs: clarify evalvcr npm package name, VCREngine vs CassetteVCR, and strict close() semantics by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/199
* feat(sarif): emit cassette verify, drift, and miss diagnostics in SARIF 2.1.0 by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/200
* feat(doctor): add evalvcr doctor cassette hygiene linter and pre-commit hooks by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/201
* feat(interop): add shared SDK conformance checks and complete the v1 schema bundle by @osirisnasbre in https://github.com/evalvcr/evalvcr/pull/202
* feat(diff,action): compare baseline reports and gate latency and token growth by @osirisnasbre in https://github.com/evalvcr/evalvcr/pull/203
* chore(deps): bump pygments from 2.21.0 to 2.21.1 in /.github by @dependabot[bot] in https://github.com/evalvcr/evalvcr/pull/205
* chore(dependabot): ignore fast-check v5 major by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/207
* chore(deps-dev): bump the dev-dependencies group with 3 updates by @dependabot[bot] in https://github.com/evalvcr/evalvcr/pull/208
* fix(doctor,verify,cli): fix ISO-8601 parsing, duplicate key paths, symlink skips, and negative budget flags by @JayDev-27 in https://github.com/evalvcr/evalvcr/pull/209
* chore(release): prepare v0.7.0 flagship release by @northgardtracker in https://github.com/evalvcr/evalvcr/pull/210

## New Contributors
* @wilsonccccc made their first contribution in https://github.com/evalvcr/evalvcr/pull/191

**Full Changelog**: https://github.com/evalvcr/evalvcr/compare/v0.6.0...v0.7.0
