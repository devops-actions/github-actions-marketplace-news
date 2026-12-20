---
title: AgentAuditKit MCP Security Scan
date: 2026-12-20 06:57:12 +00:00
tags:
  - sattyamjjain
  - GitHub Actions
draft: false
repo: https://github.com/sattyamjjain/agent-audit-kit
marketplace: https://github.com/marketplace/actions/agentauditkit-mcp-security-scan
version: v0.7.13
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  The `AgentAuditKit` GitHub Action is a static security scanner designed to audit AI agent pipelines for misconfigurations, hardcoded secrets, tool poisoning, and other security vulnerabilities across various agent platforms. It helps ensure compliance with 16 compliance frameworks and provides detailed reports of findings, allowing for easy identification and remediation of potential security issues in AI agent deployments.
---


Version updated for **https://github.com/sattyamjjain/agent-audit-kit** to version **v0.7.13**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentauditkit-mcp-security-scan) to find the latest changes.

## Action Summary

The `AgentAuditKit` GitHub Action is a static security scanner designed to audit AI agent pipelines for misconfigurations, hardcoded secrets, tool poisoning, and other security vulnerabilities across various agent platforms. It helps ensure compliance with 16 compliance frameworks and provides detailed reports of findings, allowing for easy identification and remediation of potential security issues in AI agent deployments.

## What's Changed

## Installation

**pip:**
```bash
pip install agent-audit-kit==0.7.13
```

**Docker:**
```bash
docker pull ghcr.io/sattyamjjain/agent-audit-kit:0.7.13
```

Image digest: `sha256:4b85b203dd9c740825fb61329d86f0cc12d355616c82ac986449b5cf2022d044`. `ci-templates-0.7.13.tar.gz`, attached once this release exists, holds the CI templates (GitLab, Azure Pipelines, Jenkins, Bitbucket, CircleCI, Tekton) pinned to it.

**GitHub Action:**
```yaml
- uses: sattyamjjain/agent-audit-kit@v0.7.13
  with:
    fail-on: high
```

**Standalone binaries** (no Python needed; unpack, then run `aak`, [docs/install.md](https://github.com/sattyamjjain/agent-audit-kit/blob/main/docs/install.md)):

| Platform | Archive | Extras |
|---|---|---|
| Linux x86_64 (glibc 2.28+) | `agent-audit-kit_0.7.13_linux_amd64.tar.gz` | taint, verify, pdf |
| Linux arm64 (glibc 2.28+) | `agent-audit-kit_0.7.13_linux_arm64.tar.gz` | taint, verify, pdf |
| macOS Apple silicon | `agent-audit-kit_0.7.13_darwin_arm64.tar.gz` | taint, verify, pdf |
| macOS Intel | `agent-audit-kit_0.7.13_darwin_amd64.tar.gz` | taint, pdf |
| Windows x64 | `agent-audit-kit_0.7.13_windows_amd64.zip` | taint, verify, pdf |
| Windows arm64 | `agent-audit-kit_0.7.13_windows_arm64.zip` | taint, pdf |

`agent-audit-kit_0.7.13_checksums.txt` lists their SHA-256 and carries a Sigstore signature. The binaries are not code-signed: on macOS, a browser download needs `xattr -dr com.apple.quarantine` on the unpacked directory, and Windows SmartScreen or an antivirus may warn on a new release.

**Editors and agent plugins:**

- `agent-audit-kit-0.7.13.vsix` — the VS Code extension, for **Extensions: Install from VSIX...** (attached when this release packaged it)
- `agent-audit-kit-codex-0.7.13.zip` — the agent plugin without its hooks, as OpenAI's plugin directory takes it; other hosts install from [`sattyamjjain/agent-audit-kit-plugin`](https://github.com/sattyamjjain/agent-audit-kit-plugin)

## Supply chain

- `rules.json` — deterministic rule bundle
- `rules.json.sha256` — trusted digest
- `sbom.cdx.json` / `sbom.spdx.json` — CycloneDX + SPDX SBOM of the package and its runtime dependencies
- `*.sigstore.json` — Sigstore keyless signature bundles. Verify one, and that this release's workflow signed it:

```bash
pip install "agent-audit-kit[verify]"
agent-audit-kit verify-bundle rules.json --signature rules.json.sigstore.json --tag v0.7.13
```

- The wheel, the sdist, the image and each binary archive carry SLSA build provenance signed by `build-and-attest.yml`, and the image a CycloneDX SBOM attestation. Verify them with the GitHub CLI ([docs/verify.md](https://github.com/sattyamjjain/agent-audit-kit/blob/main/docs/verify.md)):

```bash
gh attestation verify oci://ghcr.io/sattyamjjain/agent-audit-kit:0.7.13 \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.13 --deny-self-hosted-runners
pip download agent-audit-kit==0.7.13 --no-deps --dest aak-dl
gh attestation verify aak-dl/agent_audit_kit-0.7.13-py3-none-any.whl \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.13 --deny-self-hosted-runners
gh attestation verify agent-audit-kit_0.7.13_linux_amd64.tar.gz \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.13 --deny-self-hosted-runners
```


## What's Changed
* docs: record the Q1 2027 programme rulings and add it to the roadmap by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1501
* chore: refresh public coverage page by @github-actions[bot] in https://github.com/sattyamjjain/agent-audit-kit/pull/1500
* fix: start every program AAK runs from an absolute path by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1515
* chore(release): 0.7.13 by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1523


**Full Changelog**: https://github.com/sattyamjjain/agent-audit-kit/compare/v0.7.12...v0.7.13
