---
title: "VATA Sentinel MCP Pre-Deployment Check"
date: 2027-01-02 00:01:09 +00:00
tags:
  - "LHMisme420"
  - GitHub Actions
draft: false
repo: "https://github.com/LHMisme420/vata-sentinel"
marketplace: "https://github.com/marketplace/actions/vata-sentinel-mcp-pre-deployment-check"
version: "v0.12.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "VATA Sentinel is an evidence-qualified security investigation tool designed to assess incidents involving MCP (Managed Cloud Platforms) or AI agents. It analyzes available evidence such as scanner reports and traffic logs to determine the veracity of claims about potential security issues, outputs a signed report that anyone with the public key can verify. The tool supports both GitHub Action integration for automating incident checks in CI/CD pipelines and provides a command-line interface for manual investigations and reporting."
---


Version updated for **https://github.com/LHMisme420/vata-sentinel** to version **v0.12.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vata-sentinel-mcp-pre-deployment-check) to find the latest changes.

## Action Summary

VATA Sentinel is an evidence-qualified security investigation tool designed to assess incidents involving MCP (Managed Cloud Platforms) or AI agents. It analyzes available evidence such as scanner reports and traffic logs to determine the veracity of claims about potential security issues, outputs a signed report that anyone with the public key can verify. The tool supports both GitHub Action integration for automating incident checks in CI/CD pipelines and provides a command-line interface for manual investigations and reporting.

## What's Changed

Extends the offline remediation closure gate to reviewed, non-withdrawn GHSA records, including GHSA-only advisories. Existing CVE claim scopes remain compatible. Advisory and artifact evidence alone do not establish runtime remediation or deployment closure. Includes wheel, source distribution and SHA-256 manifest. GitHub-only publication.
