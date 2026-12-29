---
title: RemMap AI Security Scan
date: 2026-12-29 04:20:55 +00:00
tags:
  - remmapai
  - GitHub Actions
draft: false
repo: https://github.com/remmapai/remmap
marketplace: https://github.com/marketplace/actions/remmap-ai-security-scan
version: v0.15.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  RemMap is a unified tool that automates security scans and compliance checks for various technologies such as AI, MCP (Mature Code Practices), Agentic, ML models, Snowflake databases, and more. It integrates with multiple formats like SARIF 2.1.0, OCSF 1.3.0 Security Findings, and OWASP Top 10 lists to enhance security posture reporting across different tools.
---


Version updated for **https://github.com/remmapai/remmap** to version **v0.15.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/remmap-ai-security-scan) to find the latest changes.

## Action Summary

RemMap is a unified tool that automates security scans and compliance checks for various technologies such as AI, MCP (Mature Code Practices), Agentic, ML models, Snowflake databases, and more. It integrates with multiple formats like SARIF 2.1.0, OCSF 1.3.0 Security Findings, and OWASP Top 10 lists to enhance security posture reporting across different tools.

## What's Changed

## RemMap v0.15.2

**880 rules · 10 modules · 25 MCP tools · 509 passing tests**

### Added
- **Dependency pre-commit hook:** Added `remmap-deps` to audit package manifests, lockfiles, and registry configuration offline.
- **GitLab CI/CD component:** Added `templates/remmap.yml`, which installs a pinned RemMap release and publishes a GitLab Code Quality report.

### Fixed
- **pre-commit:** Fixed the `remmap-mcp`, `remmap-skill`, and `remmap-snowflake` hooks, which failed with "unrecognized arguments" when given multiple files. These hooks now audit the repository without receiving individual filenames.
- Updated installation examples and the default GitLab component version to 0.15.2.
- Version tests now compare the CLI version with `pyproject.toml`, so they remain consistent across releases.

### Install / Upgrade

```bash
pip install --upgrade remmap
# or run zero-install:
uvx remmap scan .
```
- Container: `ghcr.io/remmapai/remmap:0.15.2`
- GitHub Action: `uses: remmapai/remmap@v1`
- pre-commit: `remmapai/remmap`, `rev: v0.15.2`

