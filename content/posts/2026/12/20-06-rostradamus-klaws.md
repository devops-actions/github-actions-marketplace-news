---
title: klaws compliance scan
date: 2026-12-20 06:59:34 +00:00
tags:
  - rostradamus
  - GitHub Actions
draft: false
repo: https://github.com/rostradamus/klaws
marketplace: https://github.com/marketplace/actions/klaws-compliance-scan
version: v0.1.7
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Klawas is a tool that scans codebases for compliance risks in accordance with Korean laws, such as PIPA, the Network Act, the Credit Information Act, and the E-Commerce Act. It automatically identifies potential issues and maps them to specific legal provisions, both for standalone use and as an MCP server for AI coding assistants. The action is designed to help developers ensure their code complies with these regulations without relying on external tools.
---


Version updated for **https://github.com/rostradamus/klaws** to version **v0.1.7**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/klaws-compliance-scan) to find the latest changes.

## Action Summary

Klawas is a tool that scans codebases for compliance risks in accordance with Korean laws, such as PIPA, the Network Act, the Credit Information Act, and the E-Commerce Act. It automatically identifies potential issues and maps them to specific legal provisions, both for standalone use and as an MCP server for AI coding assistants. The action is designed to help developers ensure their code complies with these regulations without relying on external tools.

## What's Changed

## Highlights

**`PIPA-FLOW-001` — intra-file personal data-flow tracing for Java** (#20)

Follows a value from a possible personal-data source through assignment, string concatenation, `String.format`, `StringBuilder` and array-element writes to a log, outbound-HTTP or storage sink, and reports the path it took:

```
Trace:
  ① UserService.java:7  String s = user.getSsn();              source: 주민등록번호
  ② UserService.java:8  String msg = "registering id=" + s;    propagates via concat
  ③ UserService.java:9  log.info(msg);                         sink: log output
```

The trace is included in text output, as a `trace` array in JSON, and as `codeFlows` in SARIF. Values that pass through a masking, encryption or hashing call before the sink are not reported.

Existing detectors are unchanged. A regex finding is folded into a flow finding on the same line only when the flow finding rates that line at least as high, so `--fail-on` results for existing detectors stay the same.

## Worth knowing before upgrading

The new detector is on by default and recognises sources by identifier name. When scanned against eleven real codebases, roughly a quarter of its findings came from identifiers that only mention a personal-data word (`emailCampaign`, `accountNumberFormat`, `getRemoteAddress`) or from values looked up by personal data (`existsByEmail(email)`). Its findings are possible risks for review, like every other detector's. Tracing is intra-file and Java-only. The full list of known limitations is in #20.

## Changelog
* 171b2c834f98c94b8562b152ccf18117292f33d1 feat: add PIPA-FLOW-001 intra-file PII data-flow tracing detector (#20)



