---
title: AgentAuditKit MCP Security Scan
date: 2026-12-12 22:58:19 +00:00
tags:
  - sattyamjjain
  - GitHub Actions
draft: false
repo: https://github.com/sattyamjjain/agent-audit-kit
marketplace: https://github.com/marketplace/actions/agentauditkit-mcp-security-scan
version: v0.7.3
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  AgentAuditKit is a static security scanner designed to audit AI agent pipelines connected to the Microsoft Custom Vision Service (MCP). It identifies various misconfigurations, hard-coded secrets, tool poisoning, and trust-boundary violations across 25 different agent platforms. The action runs offline on Linux, macOS, and Windows without requiring an account or telemetry. It can be installed via pipx, pip, Docker, or binaries, and supports a variety of use cases, including scan, check-file, suppress-and-baseline, and pre-commit hooks.
---


Version updated for **https://github.com/sattyamjjain/agent-audit-kit** to version **v0.7.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentauditkit-mcp-security-scan) to find the latest changes.

## Action Summary

AgentAuditKit is a static security scanner designed to audit AI agent pipelines connected to the Microsoft Custom Vision Service (MCP). It identifies various misconfigurations, hard-coded secrets, tool poisoning, and trust-boundary violations across 25 different agent platforms. The action runs offline on Linux, macOS, and Windows without requiring an account or telemetry. It can be installed via pipx, pip, Docker, or binaries, and supports a variety of use cases, including scan, check-file, suppress-and-baseline, and pre-commit hooks.

## What's Changed

## Installation

**pip:**
```bash
pip install agent-audit-kit==0.7.3
```

**Docker:**
```bash
docker pull ghcr.io/sattyamjjain/agent-audit-kit:0.7.3
```

Image digest: `sha256:438c669ec86d4b393146e98f1a5dfbb706fa3fc0cb05e0af07f0d6f8036fd196`. `ci-templates-0.7.3.tar.gz`, attached once this release exists, holds the CI templates (GitLab, Azure Pipelines, Jenkins, Bitbucket, CircleCI, Tekton) pinned to it.

**GitHub Action:**
```yaml
- uses: sattyamjjain/agent-audit-kit@v0.7.3
  with:
    fail-on: high
```

**Standalone binaries** (no Python needed; unpack, then run `aak`, [docs/install.md](https://github.com/sattyamjjain/agent-audit-kit/blob/main/docs/install.md)):

| Platform | Archive | Extras |
|---|---|---|
| Linux x86_64 (glibc 2.28+) | `agent-audit-kit_0.7.3_linux_amd64.tar.gz` | taint, verify, pdf |
| Linux arm64 (glibc 2.28+) | `agent-audit-kit_0.7.3_linux_arm64.tar.gz` | taint, verify, pdf |
| macOS Apple silicon | `agent-audit-kit_0.7.3_darwin_arm64.tar.gz` | taint, verify, pdf |
| macOS Intel | `agent-audit-kit_0.7.3_darwin_amd64.tar.gz` | taint, pdf |
| Windows x64 | `agent-audit-kit_0.7.3_windows_amd64.zip` | taint, verify, pdf |
| Windows arm64 | `agent-audit-kit_0.7.3_windows_arm64.zip` | taint, pdf |

`agent-audit-kit_0.7.3_checksums.txt` lists their SHA-256 and carries a Sigstore signature. The binaries are not code-signed: on macOS, a browser download needs `xattr -dr com.apple.quarantine` on the unpacked directory, and Windows SmartScreen or an antivirus may warn on a new release.

**Editors and agent plugins:**

- `agent-audit-kit-0.7.3.vsix` — the VS Code extension, for **Extensions: Install from VSIX...** (attached when this release packaged it)
- `agent-audit-kit-codex-0.7.3.zip` — the agent plugin without its hooks, as OpenAI's plugin directory takes it; other hosts install from [`sattyamjjain/agent-audit-kit-plugin`](https://github.com/sattyamjjain/agent-audit-kit-plugin)

## Supply chain

- `rules.json` — deterministic rule bundle
- `rules.json.sha256` — trusted digest
- `sbom.cdx.json` / `sbom.spdx.json` — CycloneDX + SPDX SBOM of the package and its runtime dependencies
- `*.sigstore.json` — Sigstore keyless signature bundles. Verify one, and that this release's workflow signed it:

```bash
pip install "agent-audit-kit[verify]"
agent-audit-kit verify-bundle rules.json --signature rules.json.sigstore.json --tag v0.7.3
```

- The wheel, the sdist, the image and each binary archive carry SLSA build provenance signed by `build-and-attest.yml`, and the image a CycloneDX SBOM attestation. Verify them with the GitHub CLI ([docs/verify.md](https://github.com/sattyamjjain/agent-audit-kit/blob/main/docs/verify.md)):

```bash
gh attestation verify oci://ghcr.io/sattyamjjain/agent-audit-kit:0.7.3 \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.3 --deny-self-hosted-runners
pip download agent-audit-kit==0.7.3 --no-deps --dest aak-dl
gh attestation verify aak-dl/agent_audit_kit-0.7.3-py3-none-any.whl \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.3 --deny-self-hosted-runners
gh attestation verify agent-audit-kit_0.7.3_linux_amd64.tar.gz \
  --repo sattyamjjain/agent-audit-kit \
  --signer-workflow sattyamjjain/agent-audit-kit/.github/workflows/build-and-attest.yml \
  --source-ref refs/tags/v0.7.3 --deny-self-hosted-runners
```


## What's Changed
* chore: refresh public coverage page by @github-actions[bot] in https://github.com/sattyamjjain/agent-audit-kit/pull/1377
* docs(trust): record the main ruleset as applied by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1378
* fix(scanners): stand SECRET-007 down for MCP-003, read root server maps by name, drop image arch suffixes by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1383
* fix(image): upgrade glibc to Debian's CVE-2026-136270 fix by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1379
* bench(mcptox): re-measure on v0.7.2 and label the run post-tuning by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1381
* fix(pins): dispose six flyto-core records, re-judge ArcadeDB and SurrealDB by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1384
* chore(feeds): refresh the bundled malicious-release feed by @github-actions[bot] in https://github.com/sattyamjjain/agent-audit-kit/pull/1388
* fix(pins): dispose 4 records and revise 2 rulings (2026-12-09, group a) by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1386
* ci: pin what CI, the image and the fuzz build install by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1385
* test(stalls): time crafted-file rows with the collector paused by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1394
* fix(vscode): pin minimatch to 11.0.12 under vsce by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1395
* feat(proxy): pass the TypeScript SDK client and drop the experimental label by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1382
* docs(releasing): correct the owner setup steps checked on 10 Dec by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1397
* chore(bench): pin blind verdict samples for three held measurements by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1387
* fix(surfaces): mark Amp workspace MCP servers as loaded after approval by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1396
* fix(pins): dispose issues 1389 to 1393 and 17 records the watcher held by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1399
* fix(pins): dispose the 19 records the watcher held after batch a by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1400
* docs(report): say what AAK-MCP-001 reads in the v1.9 headline by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1402
* chore(vscode): use the site mark as the extension icon by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1401
* docs: show the OpenSSF Best Practices passing badge (project 17948) by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1398
* feat(rules): report text that asks an agent to send back its host identity by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1407
* chore(feeds): refresh the bundled malicious-release feed by @github-actions[bot] in https://github.com/sattyamjjain/agent-audit-kit/pull/1403
* feat(rules): report two MIOU loader shapes in Python source by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1408
* feat(rules): report customer-facing AI with no stated limits or human path by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1409
* test: time the DeepSeek reader with the collector paused by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1410
* feat(feeds): map GitHub repository-only NVD records via registries by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1411
* feat(rules): report the installed LM Studio's release under --machine (CVE-2026-133995, CVE-2026-119979) by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1412
* fix(pins): dispose issues 1404 to 1406 and 49 records the orders name by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1413
* feat(rules): report uv and pnpm below their advisory fixes by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1414
* feat(rules): read MCPJungle's mode and reach in the gateway table by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1415
* chore(cve): dispose issues 1416 to 1420, Spring Tools out of scope by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1423
* chore(release): 0.7.3 by @sattyamjjain in https://github.com/sattyamjjain/agent-audit-kit/pull/1424

## New Contributors
* @github-actions[bot] made their first contribution in https://github.com/sattyamjjain/agent-audit-kit/pull/1377

**Full Changelog**: https://github.com/sattyamjjain/agent-audit-kit/compare/v0.7.2...v0.7.3
