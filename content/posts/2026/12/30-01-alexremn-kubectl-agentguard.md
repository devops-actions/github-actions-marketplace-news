---
title: kubectl-agentguard audit
date: 2026-12-30 01:36:57 +00:00
tags:
  - alexremn
  - GitHub Actions
draft: false
repo: https://github.com/alexremn/kubectl-agentguard
marketplace: https://github.com/marketplace/actions/kubectl-agentguard-audit
version: v0.25.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  `kubectl agentguard` is a tool that audits Kubernetes RBAC and EKS IAM permissions to identify potential risks associated with prompt-injected or buggy AI agents. It analyzes ServiceAccounts, roles, bindings, and workloads in a cluster or local manifests to detect grants that allow an identity to read Secrets, run commands in pods, escalate its own privileges, or delete stateful resources. The tool provides detailed explanations of permissions, shows who gets to them, and proposes narrower roles for improved security.
---


Version updated for **https://github.com/alexremn/kubectl-agentguard** to version **v0.25.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kubectl-agentguard-audit) to find the latest changes.

## Action Summary

`kubectl agentguard` is a tool that audits Kubernetes RBAC and EKS IAM permissions to identify potential risks associated with prompt-injected or buggy AI agents. It analyzes ServiceAccounts, roles, bindings, and workloads in a cluster or local manifests to detect grants that allow an identity to read Secrets, run commands in pods, escalate its own privileges, or delete stateful resources. The tool provides detailed explanations of permissions, shows who gets to them, and proposes narrower roles for improved security.

## What's Changed

Audit Kubernetes RBAC and EKS IAM for what a prompt-injected or buggy AI agent could do with its permissions.

### Commands
- **`audit`**: thirteen rules (AG001-AG013) over ServiceAccounts, roles, bindings and workloads, from a live cluster or from local manifests, plus Terraform/JSON IAM policies with `--iam-dir`. Output as table, JSON, YAML or SARIF; exit code 2 when findings reach `--fail-on`, and 1 on warnings with `--strict`. With `--baseline`, only findings that an earlier audit does not have. With `--exceptions`, without the findings that a file accepts, each with a reason. With `--rules`, also rules of your own, as in `explain` and `suggest`.
- **`explain`**: the effective RBAC permissions of one subject, the bindings they come from, its findings, the escalation paths and a blast-radius level.
- **`paths`**: how an identity gets to cluster-admin, to every Secret, to administrator access in AWS or to another subject over any number of steps, with the grant behind each step; with `--to`, who gets there. `--to data-loss` shows who can destroy the data of each PersistentVolumeClaim, and `--to pvc:<namespace>/<name>` of one. With `--with`, which paths a change would add or remove before it is applied, also for new pods; exit code 2 when it adds one. On EKS, also the way from an IAM role into the cluster, through access entries and `aws-auth`, and who can let itself in by changing them.
- **`who-can`**: who has a permission, and who can get to it over other identities.
- **`suggest`**: a narrower Role/ClusterRole proposal without what AG001-AG006 and AG010-AG013 flag, printed for review and never applied.

The tool only reads: against a cluster it issues `list` requests and nothing else, and it never reads Secrets. It is a static audit: it cannot tell which permissions a workload really uses, and a clean result is not proof of safety. The README lists the limits.

### Install
```sh
# Homebrew
brew install alexremn/tap/kubectl-agentguard
# krew, once the plugin is accepted into krew-index
kubectl krew install agentguard
```
Or take a static binary from the assets below and put it on `PATH`. In GitHub Actions: `uses: alexremn/kubectl-agentguard@v0.25.0`.

---

<!-- Release notes generated using configuration in .github/release.yml at v0.25.0 -->

## What's Changed
### Other changes
* feat: follow the owner references of a claim to data loss by @alexremn in https://github.com/alexremn/kubectl-agentguard/pull/83
* docs: prepare the release of v0.25.0 by @alexremn in https://github.com/alexremn/kubectl-agentguard/pull/84


**Full Changelog**: https://github.com/alexremn/kubectl-agentguard/compare/v0.24.0...v0.25.0


