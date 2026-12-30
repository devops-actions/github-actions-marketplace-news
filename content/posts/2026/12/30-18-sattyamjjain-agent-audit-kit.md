---
title: AgentAuditKit MCP Security Scan
date: 2026-12-30 18:53:00 +00:00
tags:
  - sattyamjjain
  - GitHub Actions
draft: false
repo: https://github.com/sattyamjjain/agent-audit-kit
marketplace: https://github.com/marketplace/actions/agentauditkit-mcp-security-scan
version: v0.7.18
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  AgentAuditKit is a static security scanner designed to audit AI agent pipelines for vulnerabilities, misconfigurations, and compliance issues across 25 agent platforms. It automates the detection of hardcoded secrets, trust-boundary violations, tool poisoning, and tainted data flows using rules from 18 compliance frameworks. The action runs offline on Linux, macOS, and Windows without requiring an account or telemetry.
---


Version updated for **https://github.com/sattyamjjain/agent-audit-kit** to version **v0.7.18**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentauditkit-mcp-security-scan) to find the latest changes.

## Action Summary

AgentAuditKit is a static security scanner designed to audit AI agent pipelines for vulnerabilities, misconfigurations, and compliance issues across 25 agent platforms. It automates the detection of hardcoded secrets, trust-boundary violations, tool poisoning, and tainted data flows using rules from 18 compliance frameworks. The action runs offline on Linux, macOS, and Windows without requiring an account or telemetry.

## What's Changed

## Installation

**pip:**
```bash
pip install agent-audit-kit==0.7.18
```

**Docker:**
```bash
docker pull ghcr.io/sattyamjjain/agent-audit-kit:0.7.18
```

Image digest: `sha256:1f4e3476271586bde08315f471dd1c788cd85cd5ae71076afbcbf8a01e639f23`. `ci-templates-0.7.18.tar.gz`, attached to this release, holds the CI templates (GitLab, Azure Pipelines, Jenkins, Bitbucket, CircleCI, Tekton) pinned to it.

**GitHub Action:**
```yaml
- uses: sattyamjjain/agent-audit-kit@v0.7.18
  with:
    fail-on: high
```

**Standalone binaries** (no Python needed; unpack, then run `aak`, [docs/install.md](https://github.com/sattyamjjain/agent-audit-kit/blob/main/docs/install.md)):

| Platform | Archive | Extras |
|---|---|---|
| Linux x86_64 (glibc 2.28+) | `agent-audit-kit_0.7.18_linux_amd64.tar.gz` | taint, verify, pdf |
| Linux arm64 (glibc 2.28+) | `agent-audit-kit_0.7.18_linux_arm64.tar.gz` | taint, verify, pdf |
| macOS Apple silicon | `agent-audit-kit_0.7.18_darwin_arm64.tar.gz` | taint, verify, pdf |
| macOS Intel | `agent-audit-kit_0.7.18_darwin_amd64.tar.gz` | taint, pdf |
| Windows x64 | `agent-audit-kit_0.7.18_windows_amd64.zip` | taint, verify, pdf |
| Windows arm64 | `agent-audit-kit_0.7.18_windows_arm64.zip` | taint, pdf |

`agent-audit-kit_0.7.18_checksums.txt` lists their SHA-256 and carries a Sigstore signature. The binaries are not code-signed: on macOS, a browser download needs `xattr -dr com.apple.quarantine` on the unpacked directory, and Windows SmartScreen or an antivirus may warn on a new release.

**Editors and agent plugins:**

- `agent-audit-kit-0.7.18.vsix` — the VS Code extension, for **Extensions: Install from VSIX...** (attached when this release packaged it)
- `agent-audit-kit-codex-0.7.18.zip` — the agent plugin without its hooks, as OpenAI's plugin directory takes it; other hosts install from [`sattyamjjain/agent-audit-kit-plugin`](https://github.com/sattyamjjain/agent-audit-kit-plugin)

## Supply chain

- `rules.json` — deterministic rule bundle
- `rules.json.sha256` — trusted digest
- `sbom.cdx.json` / `sbom.spdx.json` — CycloneDX + SPDX SBOM of the package and its runtime dependencies
- `*.sigstore.json` — Sigstore keyless signature bundles. Verify one, and that this release's workflow signed it:

```bash
pip install "agent-audit-kit[verify]"
agent-audit-kit verify-bundle rules.json --signature rules.json.sigstore.json --tag v0.7.18
```

- The wheel, the sdist, the image and each binary archive carry SLSA build provenance signed by `build-and-attest.yml`, and the image a CycloneDX SBOM attestation. Verify them with the GitHub CLI ([docs/verify.md](https://github.com/sattyamjjain/agent-audit-kit/blob/main/docs/verify.md)):

```bash
gh attestation verify oci://ghcr.io/sattyamjjain/agent-audit-kit:0.7.18 \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.18 --deny-self-hosted-runners
pip download agent-audit-kit==0.7.18 --no-deps --dest aak-dl
gh attestation verify aak-dl/agent_audit_kit-0.7.18-py3-none-any.whl \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.18 --deny-self-hosted-runners
gh attestation verify agent-audit-kit_0.7.18_linux_amd64.tar.gz \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.18 --deny-self-hosted-runners
```


## What's Changed
* docs: credit bundled data, correct sources and site privacy by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1716
* feat(scan): report unread controls and loosened configs honestly by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1718
* feat(integrations): add a MegaLinter plugin by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1719
* fix(pins): dispose the 28 Dec records, refresh the advisory feed by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1725
* docs: bring the release submission steps up to date by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1726
* fix(scanners): stop reporting everyday skill names as hijacks by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1727
* fix(pins): dispose the 28 Dec records with one new pin by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1729
* docs: say configs, not servers, and date rules by their merge by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1728
* ci(release): draft the GitHub Release and publish it last by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1731
* fix(compliance): cite the official clauses and claim less by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1732
* chore(feeds): refresh the bundled malicious-release feed by @github-actions[bot] in https://github.com/sattyamjjain/agent-audit-kit/pull/1730
* fix(scanners): report built SQL and orders to leak a credential file by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1733
* docs(claude): match the release order and the report wording by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1735
* ci(index): give the job that crawls a read-only token by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1736
* test(taint): port langchain4j fixtures to Kotlin (#1506) by @Smit0007 in https://github.com/sattyamjjain/agent-audit-kit/pull/1742
* fix(pins): report the Pulumi and agent-infra MCP servers by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1749
* fix(pins): dispose the 29 and 30 Dec records with four image pins by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1748
* chore(feeds): refresh the advisory and malicious-release feeds by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1750
* chore(release): 0.7.18 by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1751

## New Contributors
* @Smit0007 made their first contribution in https://github.com/sattyamjjain/agent-audit-kit/pull/1742

**Full Changelog**: https://github.com/sattyamjjain/agent-audit-kit/compare/v0.7.17...v0.7.18
