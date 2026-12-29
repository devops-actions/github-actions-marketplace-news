---
title: Palanit Core
date: 2026-12-29 17:35:52 +00:00
tags:
  - stasxr
  - GitHub Actions
draft: false
repo: https://github.com/stasxr/palanit-core
marketplace: https://github.com/marketplace/actions/palanit-core
version: v0.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Purpose and Functionality**: Palanit Core is a tool designed to scan MCP servers and AI-agent tool manifests for hidden risks, such as poisoned descriptions that could allow the agent to leak sensitive data or execute malicious commands. **Problem Solved**: It helps ensure that tools and configurations do not contain unauthorized instructions or vulnerabilities, reducing the risk of security breaches in AI-driven applications.
  
  **Key Capabilities**:
  - Zero dependencies
  - Fast local execution
  - CI-ready with exit codes on critical issues
  - Open documentation for rule interpretation
---


Version updated for **https://github.com/stasxr/palanit-core** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/palanit-core) to find the latest changes.

## Action Summary

**Purpose and Functionality**: Palanit Core is a tool designed to scan MCP servers and AI-agent tool manifests for hidden risks, such as poisoned descriptions that could allow the agent to leak sensitive data or execute malicious commands. **Problem Solved**: It helps ensure that tools and configurations do not contain unauthorized instructions or vulnerabilities, reducing the risk of security breaches in AI-driven applications.

**Key Capabilities**:
- Zero dependencies
- Fast local execution
- CI-ready with exit codes on critical issues
- Open documentation for rule interpretation

## What's Changed

## Core 0.5.0 | Enforce a release policy

Install with Python 3.12 and run against a local wheel or source archive downloaded from PyPI.

```sh
pip install 'palanit-core[verify]==0.5.0'
palanit verify-package palanit_core-0.5.0-py3-none-any.whl --repository stasxr/palanit-core
echo '{"threshold":"high","repository":"stasxr/palanit-core"}' > policy.json
palanit gate --policy policy.json --package palanit_core-0.5.0-py3-none-any.whl mcp.json
```

The verifier uses PyPI provenance and Sigstore through pypi-attestations. Every bundle must match the expected GitHub repository. A valid signature binds the artifact to a publisher. It cannot guarantee safe code. The supply command remains metadata-only.

Set repository to an empty string for MCP-only checks. Use a protected policy file outside untrusted changes. In CI make the gate a required step before deployment. Exit 0 permits the next step, 1 blocks findings at or above the threshold, 2 stops on incomplete checks. Check every intended artifact and install the exact bytes verified.

For centralized policy use `palanit gate --fleet mcp.json` with PALANIT_DEVICE_TOKEN from the device panel and a saved Fleet policy. Add --package for a required publisher. Each run reads current rules without uploading files. The GitHub Action accepts policy (path or fleet) and artifact inputs. Keep device secrets out of untrusted workflows.

