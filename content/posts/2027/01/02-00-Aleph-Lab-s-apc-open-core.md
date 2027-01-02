---
title: "Aleph APC Exact Permit Guard"
date: 2027-01-02 00:35:47 +00:00
tags:
  - "Aleph-Lab-s"
  - GitHub Actions
draft: false
repo: "https://github.com/Aleph-Lab-s/apc-open-core"
marketplace: "https://github.com/marketplace/actions/aleph-apc-exact-permit-guard"
version: "v0.4.2"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Aleph APC is a local authorization guard that verifies Ed25519-signed permits against exact action, resource, and parameters at the execution boundary. It ensures no mismatches occur before protected handlers run, protecting AI-agent and MCP tool calls from unauthorized or tampered-with inputs. The action automates permission verification for precise access control in development environments without requiring integration with AWS IAM tools."
---


Version updated for **https://github.com/Aleph-Lab-s/apc-open-core** to version **v0.4.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aleph-apc-exact-permit-guard) to find the latest changes.

## Action Summary

Aleph APC is a local authorization guard that verifies Ed25519-signed permits against exact action, resource, and parameters at the execution boundary. It ensures no mismatches occur before protected handlers run, protecting AI-agent and MCP tool calls from unauthorized or tampered-with inputs. The action automates permission verification for precise access control in development environments without requiring integration with AWS IAM tools.

## What's Changed

## Aleph APC Developer Kit v0.4.2

This release advances the Aleph APC MCP Guard to version 0.4.2.

### Highlights
- Ed25519-signed authorization permits.
- Exact action, resource and parameter verification.
- Fail-closed execution guard.
- Local MCP server and CLI tooling.
- Explicit documentation of security boundaries and limitations.

### Security note
Nonce protection in this Developer Kit is process-local and in-memory. Production deployments require managed signing-key custody and durable replay protection.

Full documentation: https://github.com/Aleph-Lab-s/apc-open-core
