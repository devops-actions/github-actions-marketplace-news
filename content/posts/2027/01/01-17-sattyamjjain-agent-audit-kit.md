---
title: AgentAuditKit MCP Security Scan
date: 2027-01-01 17:49:56 +00:00
tags:
  - sattyamjjain
  - GitHub Actions
draft: false
repo: https://github.com/sattyamjjain/agent-audit-kit
marketplace: https://github.com/marketplace/actions/agentauditkit-mcp-security-scan
version: v0.7.19
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  **AgentAuditKit** is a tool designed to audit AI agent pipelines and systems. It identifies misconfigurations, hardcoded secrets, trust boundary violations, tainted data flows, and other security vulnerabilities across various agent platforms. By running offline on Linux, macOS, and Windows, AgentAuditKit provides an independent assessment of the security posture of AI agents, mapping findings to compliance frameworks for easy remediation.
---


Version updated for **https://github.com/sattyamjjain/agent-audit-kit** to version **v0.7.19**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentauditkit-mcp-security-scan) to find the latest changes.

## Action Summary

**AgentAuditKit** is a tool designed to audit AI agent pipelines and systems. It identifies misconfigurations, hardcoded secrets, trust boundary violations, tainted data flows, and other security vulnerabilities across various agent platforms. By running offline on Linux, macOS, and Windows, AgentAuditKit provides an independent assessment of the security posture of AI agents, mapping findings to compliance frameworks for easy remediation.

## What's Changed

## Installation

**pip:**
```bash
pip install agent-audit-kit==0.7.19
```

**Docker:**
```bash
docker pull ghcr.io/sattyamjjain/agent-audit-kit:0.7.19
```

Image digest: `sha256:b8bfb8e1a038735e4d0d557e1e9ad55b4e771767ee713758e0ac4aa2a173882e`. `ci-templates-0.7.19.tar.gz`, attached to this release, holds the CI templates (GitLab, Azure Pipelines, Jenkins, Bitbucket, CircleCI, Tekton) pinned to it.

**GitHub Action:**
```yaml
- uses: sattyamjjain/agent-audit-kit@v0.7.19
  with:
    fail-on: high
```

**Standalone binaries** (no Python needed; unpack, then run `aak`, [docs/install.md](https://github.com/sattyamjjain/agent-audit-kit/blob/main/docs/install.md)):

| Platform | Archive | Extras |
|---|---|---|
| Linux x86_64 (glibc 2.28+) | `agent-audit-kit_0.7.19_linux_amd64.tar.gz` | taint, verify, pdf |
| Linux arm64 (glibc 2.28+) | `agent-audit-kit_0.7.19_linux_arm64.tar.gz` | taint, verify, pdf |
| macOS Apple silicon | `agent-audit-kit_0.7.19_darwin_arm64.tar.gz` | taint, verify, pdf |
| macOS Intel | `agent-audit-kit_0.7.19_darwin_amd64.tar.gz` | taint, pdf |
| Windows x64 | `agent-audit-kit_0.7.19_windows_amd64.zip` | taint, verify, pdf |
| Windows arm64 | `agent-audit-kit_0.7.19_windows_arm64.zip` | taint, pdf |

`agent-audit-kit_0.7.19_checksums.txt` lists their SHA-256 and carries a Sigstore signature. The binaries are not code-signed: on macOS, a browser download needs `xattr -dr com.apple.quarantine` on the unpacked directory, and Windows SmartScreen or an antivirus may warn on a new release.

**Editors and agent plugins:**

- `agent-audit-kit-0.7.19.vsix` — the VS Code extension, for **Extensions: Install from VSIX...** (attached when this release packaged it)
- `agent-audit-kit-codex-0.7.19.zip` — the agent plugin without its hooks, as OpenAI's plugin directory takes it; other hosts install from [`sattyamjjain/agent-audit-kit-plugin`](https://github.com/sattyamjjain/agent-audit-kit-plugin)

## Supply chain

- `rules.json` — deterministic rule bundle
- `rules.json.sha256` — trusted digest
- `sbom.cdx.json` / `sbom.spdx.json` — CycloneDX + SPDX SBOM of the package and its runtime dependencies
- `*.sigstore.json` — Sigstore keyless signature bundles. Verify one, and that this release's workflow signed it:

```bash
pip install "agent-audit-kit[verify]"
agent-audit-kit verify-bundle rules.json --signature rules.json.sigstore.json --tag v0.7.19
```

- The wheel, the sdist, the image and each binary archive carry SLSA build provenance signed by `build-and-attest.yml`, and the image a CycloneDX SBOM attestation. Verify them with the GitHub CLI ([docs/verify.md](https://github.com/sattyamjjain/agent-audit-kit/blob/main/docs/verify.md)):

```bash
gh attestation verify oci://ghcr.io/sattyamjjain/agent-audit-kit:0.7.19 \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.19 --deny-self-hosted-runners
pip download agent-audit-kit==0.7.19 --no-deps --dest aak-dl
gh attestation verify aak-dl/agent_audit_kit-0.7.19-py3-none-any.whl \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.19 --deny-self-hosted-runners
gh attestation verify agent-audit-kit_0.7.19_linux_amd64.tar.gz \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.19 --deny-self-hosted-runners
```


## What's Changed
* fix(proxy): stop on every SIGTERM and Ctrl+C by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1757
* docs(pins): name the four newest images in the module docstring by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1758
* docs(kb): record how the 0.7.18 PyPI approval was given by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1761
* test(proxy): wait for every exchange before reading the log by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1762
* docs(quickstart): add an OpenCode quickstart page (#1503) by @Fourfire-lee in https://github.com/sattyamjjain/agent-audit-kit/pull/1755
* docs(changelog): list the OpenCode quickstart under Unreleased by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1764
* fix(pins): stop reporting the fixed agent-infra 1.2.30 by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1777
* chore(feeds): refresh the malicious-release and advisory feeds by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1778
* fix(pins): dispose the 30 and 31 Dec records by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1779
* chore(release): 0.7.19 by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1781

## New Contributors
* @Fourfire-lee made their first contribution in https://github.com/sattyamjjain/agent-audit-kit/pull/1755

**Full Changelog**: https://github.com/sattyamjjain/agent-audit-kit/compare/v0.7.18...v0.7.19
