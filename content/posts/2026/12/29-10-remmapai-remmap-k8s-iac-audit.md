---
title: RemMap K8s & IaC Audit
date: 2026-12-29 10:13:54 +00:00
tags:
  - remmapai
  - GitHub Actions
draft: false
repo: https://github.com/remmapai/remmap-k8s-iac-audit
marketplace: https://github.com/marketplace/actions/remmap-k8s-iac-audit
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `remmap-k8s-iac-audit`, automates security and PQC readiness audits of Kubernetes manifests, Helm charts, Kustomize overlays, Terraform HCL/Plan JSON, AWS CloudFormation, Dockerfiles, and Docker Compose. It supports offline operations with zero dependencies and includes built-in line-tracked parsers for multiple formats. The action provides actionable fixes through `--fix` outputs and SARIF 2.1.0 format for GitHub Code Scanning.
---


Version updated for **https://github.com/remmapai/remmap-k8s-iac-audit** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/remmap-k8s-iac-audit) to find the latest changes.

## Action Summary

This GitHub Action, `remmap-k8s-iac-audit`, automates security and PQC readiness audits of Kubernetes manifests, Helm charts, Kustomize overlays, Terraform HCL/Plan JSON, AWS CloudFormation, Dockerfiles, and Docker Compose. It supports offline operations with zero dependencies and includes built-in line-tracked parsers for multiple formats. The action provides actionable fixes through `--fix` outputs and SARIF 2.1.0 format for GitHub Code Scanning.

## What's Changed

## What's New in v0.3.0

### New Parsers & Format Support (100% Offline, Pure Python 3.10+ Stdlib)
- **Offline Helm `templates/*.yaml` auditing**: safely normalizes Go template expressions (`{{ ... }}`) with 1-to-1 line tracking and cross-checks `.Values.*` references against companion `values.yaml` defaults (`HLM001`).
- **AWS CloudFormation** (`*.template`, `AWSTemplateFormatVersion` YAML/JSON including `!Ref`/`!Sub`/`!Join` tags) with `CFN001`–`CFN002` and full IaC/PQC rule coverage.
- **Kustomize** (`kustomization.yaml` + local strategic-merge overlay patches) with `HLM002` unpinned remote URL & plaintext `secretGenerator` detection.
- **Terraform Plan JSON** (`terraform show -json`, walking `planned_values` + `child_modules` + `resource_changes`).

### 34 New Security & Post-Quantum Cryptography (PQC) Rules (31 -> 65 Total)
- **Kubernetes & Pod Security Standards (`K8S013`–`K8S022`)**: missing default-deny `NetworkPolicy`, missing/unconfined `seccompProfile`, non-sensitive `hostPath`, `hostPort`, high-risk RBAC (secrets read, `pods/exec`, `impersonate`), unsafe `procMount`/`sysctls`, AppArmor/SELinux, `default` namespace / `shareProcessNamespace`, anonymous RBAC bindings, and Ingress HTTPS redirect disabled.
- **Terraform & CloudFormation IaC (`IAC009`–`IAC024`, `CFN001`–`CFN002`)**: EC2 IMDSv2 required, public RDS/EBS snapshots, KMS automatic key rotation, S3 Public Access Block & SSE/versioning, EBS encryption, public subnet/default SG, RDS backup/deletion protection, CloudTrail multi-region & log validation, CloudWatch/SNS/SQS KMS encryption, unauthenticated Lambda URL/API Gateway, ECR immutability & scan-on-push, wildcard IAM trust Principal, EKS control-plane logs & secrets encryption, Terraform S3 state encryption, and CloudFront HTTP enforcement.
- **Post-Quantum Cryptography Readiness (`PQC001`–`PQC004`, mapped to NIST FIPS 203/204/205 & CNSA 2.0)**: quantum-vulnerable pre-TLS-1.3 policies, `cert-manager` `Certificate` classical RSA-2048/ECDSA P-256 without PQC migration metadata, AWS/GCP/Azure KMS asymmetric RSA-2048/P-256 keys, and classical-only ECDH curves / `tls_private_key` resources.

### Shared Cross-Cutting CLI & SARIF 2.1.0 Enhancements
- **`--changed-since <git-ref>`**: PR diff mode auditing only files added/modified since `<git-ref>`.
- **`--fix` & `--fix-apply`**: deterministic unified diffs and optional in-place remediation for safe fixes (`allowPrivilegeEscalation: false`, `readOnlyRootFilesystem: true`, `http_tokens = "required"`, `enable_key_rotation = true`, etc.).
- **SARIF 2.1.0 `fixes` (`artifactChanges`)**: populated on fixable findings for actionable fixes in GitHub Code Scanning.
