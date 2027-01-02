---
title: "GuardBee MCP Security Scan"
date: 2027-01-02 00:05:29 +00:00
tags:
  - "GuardBee"
  - GitHub Actions
draft: false
repo: "https://github.com/GuardBee/mcp-security-scan-action"
marketplace: "https://github.com/marketplace/actions/guardbee-mcp-security-scan"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action automates the security scanning of MCP (Microcontroller Programming) servers by checking for various vulnerabilities in the code, configuration files, and tool usage. It runs on every push or pull request and fails the job if it finds high or critical security issues according to the OWASP MCP Top 10 standards. The action reads and checks files without executing any server instances, providing a comprehensive security assessment with options for customizing the scan results and uploading findings to GitHub code scanning for further analysis."
---


Version updated for **https://github.com/GuardBee/mcp-security-scan-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/guardbee-mcp-security-scan) to find the latest changes.

## Action Summary

This GitHub Action automates the security scanning of MCP (Microcontroller Programming) servers by checking for various vulnerabilities in the code, configuration files, and tool usage. It runs on every push or pull request and fails the job if it finds high or critical security issues according to the OWASP MCP Top 10 standards. The action reads and checks files without executing any server instances, providing a comprehensive security assessment with options for customizing the scan results and uploading findings to GitHub code scanning for further analysis.

## What's Changed

First release. Checks MCP server code, MCP configs and agent skills for the OWASP MCP Top 10 on every pull request.

```yaml
- uses: actions/checkout@v4
- uses: GuardBee/mcp-security-scan-action@v1
```

Runs on your runner. No account, no API key, no telemetry. Scanner versions: mcp-owasp-scan 0.8.8, mcp-config-auditor 0.17.4.
