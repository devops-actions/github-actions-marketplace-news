---
title: "mcpcheck MCP Security Scanner"
date: 2027-01-02 09:32:57 +00:00
tags:
  - "yukthi213-debug"
  - GitHub Actions
draft: false
repo: "https://github.com/yukthi213-debug/mcpcheck"
marketplace: "https://github.com/marketplace/actions/mcpcheck-mcp-security-scanner"
version: "v0.4.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The `mcpcheck` action is a security scanner and linter designed to check MCP servers, detecting various risks in tool definitions, runtime behavior, client configurations, and releases. It provides detailed reports with risk levels and fixes, covering schema validation, runtime errors, configuration issues, and release-breaking changes. The tool uses an independent benchmark of 485 published attacks to ensure high detection rates."
---


Version updated for **https://github.com/yukthi213-debug/mcpcheck** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcpcheck-mcp-security-scanner) to find the latest changes.

## Action Summary

The `mcpcheck` action is a security scanner and linter designed to check MCP servers, detecting various risks in tool definitions, runtime behavior, client configurations, and releases. It provides detailed reports with risk levels and fixes, covering schema validation, runtime errors, configuration issues, and release-breaking changes. The tool uses an independent benchmark of 485 published attacks to ensure high detection rates.

## What's Changed

**mcpcheck 0.4.0: independent benchmark, stronger detection, risk levels, HTML reports**

- **Independent benchmark:** prompt-injection detection scored on MCPTox (AAAI 2026): 485 published attacks + 362 real tools from 45 real MCP servers. Held-out test split: **6.0% -> 91.2% of attacks caught, 0 false alarms on 260 real tools**. Reproduce with `npm run benchmark` ([method and limits](https://github.com/yukthi213-debug/mcpcheck/blob/main/docs/benchmark.md)).
- **Better injection detection:** priority/authority claims, hidden extra tool calls, argument tampering, secret and env theft, 9 other languages, look-alike characters, base64-hidden text, tool shadowing.
- **Risk levels:** every finding is critical / high / medium / low, in every format; SARIF severity follows it. New `--fail-level` option and Action input.
- **HTML security report:** `--also html=report.html` (Action: `html-file`), one self-contained, escaped page.

Usage: `uses: yukthi213-debug/mcpcheck@v0.4.0` or `npx @yukthi_213/mcpcheck`. Full notes in the [CHANGELOG](https://github.com/yukthi213-debug/mcpcheck/blob/main/CHANGELOG.md).
