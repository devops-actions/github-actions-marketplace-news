---
title: Kubernetes RBAC & Pod Security Audit
date: 2026-12-31 09:17:51 +00:00
tags:
  - walterwagner
  - GitHub Actions
draft: false
repo: https://github.com/walterwagner/kube-rbac-audit
marketplace: https://github.com/marketplace/actions/kubernetes-rbac-pod-security-audit
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `kube-rbac-audit`, automates the auditing of Kubernetes manifests for security violations such as RBAC privilege escalation and Pod Security boundary issues. It detects various rules like dangerous capabilities, broad group bindings, and unauthorized access to secrets or service accounts tokens. The tool outputs detailed reports in multiple formats including text, JSON, Markdown, and SARIF v2.1.0 for integration with GitHub Code Scanning.
---


Version updated for **https://github.com/walterwagner/kube-rbac-audit** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kubernetes-rbac-pod-security-audit) to find the latest changes.

## Action Summary

This GitHub Action, `kube-rbac-audit`, automates the auditing of Kubernetes manifests for security violations such as RBAC privilege escalation and Pod Security boundary issues. It detects various rules like dangerous capabilities, broad group bindings, and unauthorized access to secrets or service accounts tokens. The tool outputs detailed reports in multiple formats including text, JSON, Markdown, and SARIF v2.1.0 for integration with GitHub Code Scanning.

## What's Changed

## What's Changed
* ci: add CodeQL security-extended analysis for Go by @walterwagner in https://github.com/walterwagner/kube-rbac-audit/pull/3
* feat: add KRA007/KRA107/KRA108 rules and Markdown output (v0.2.0) by @walterwagner in https://github.com/walterwagner/kube-rbac-audit/pull/4

## New Contributors
* @walterwagner made their first contribution in https://github.com/walterwagner/kube-rbac-audit/pull/3

**Full Changelog**: https://github.com/walterwagner/kube-rbac-audit/compare/v0.1.0...v0.2.0
