---
title: GateZero MCP Scan
date: 2026-12-30 00:43:10 +00:00
tags:
  - gatezero-hq
  - GitHub Actions
draft: false
repo: https://github.com/gatezero-hq/gatezero
marketplace: https://github.com/marketplace/actions/gatezero-mcp-scan
version: v0.3.6
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  GateZero is a deterministic, fail-closed firewall that monitors and controls API calls made by AI agents. It prevents unauthorized actions by enforcing policies and audits every call, ensuring security without relying on machine learning models. The tool helps organizations ensure compliance with security standards like OWASP Top 10 by scanning configurations and generating fail-closed policies for approval before execution.
---


Version updated for **https://github.com/gatezero-hq/gatezero** to version **v0.3.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gatezero-mcp-scan) to find the latest changes.

## Action Summary

GateZero is a deterministic, fail-closed firewall that monitors and controls API calls made by AI agents. It prevents unauthorized actions by enforcing policies and audits every call, ensuring security without relying on machine learning models. The tool helps organizations ensure compliance with security standards like OWASP Top 10 by scanning configurations and generating fail-closed policies for approval before execution.

## What's Changed

`v0.3.6` eliminates placeholder false positives in secret scanning, brings the browser scanner and its redaction output to parity with the CLI, and updates the MCP README audit scorecard to reflect manual verification.

Install:
```bash
npm install gatezero-core@0.3.6
```

### Fixed
- **Placeholder false positives (`src/scan/secrets.ts` & `docs/index.html`):** Placeholder examples (`your_api_token`, `YOUR_API_KEY`, `REPLACE_ME_WITH_TOKEN`, `AKIAIOSFODNN7EXAMPLE`, `ghp_xxxx...`, masked samples, variable references, and file paths) are no longer flagged as `CRITICAL` plaintext secrets, while realistic or unclear credentials are still caught.
- **Multi-match database URLs:** Fixed both CLI and browser scanners so a placeholder password earlier in a value cannot mask a real credential later in the same value.
- **Browser scanner detection & "Copy Redacted JSON" parity (`docs/index.html`):**
  - Redacts separate-argument secret CLI flags (`["--api-key", "VALUE"]`) in addition to `"--api-key=VALUE"`.
  - Detects and redacts non-`Authorization` secret headers (e.g. `X-Api-Key`), raw `Authorization` header keys, secrets in server URLs/paths, database URLs in `args`, and known token formats in `args`.
  - Redacts URLs shown in unencrypted-HTTP warnings.

### Changed
- **Audit scorecard & docs (`docs/index.html`, `docs/top-100-data.json`, `docs/top-100-mcp-audit.md`, `docs/top-28-mcp-audit.md`):** Updated figures and labels after manual verification of all flagged values (100-README set: **70%** unpinned packages, **23%** README config templates showing placeholder API keys in JSON, **6%** CLI-flag patterns, **10%** insecure install patterns, **77%** at least one risk, **0** real exposed credentials).
- **Repo hygiene:** Added `audit_output/` to `.gitignore` and added a top-of-file warning to `scripts/audit_top100_mcp.py`.
