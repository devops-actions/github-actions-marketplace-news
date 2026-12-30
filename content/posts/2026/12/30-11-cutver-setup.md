---
title: Setup Cutver
date: 2026-12-30 11:23:29 +00:00
tags:
  - cutver
  - GitHub Actions
draft: false
repo: https://github.com/cutver/setup
marketplace: https://github.com/marketplace/actions/setup-cutver
version: v1.5.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of downloading and verifying the Cutver CLI tool, which includes both `cutver` and its MCP binary for version 1.0+ releases. It supports cross-platform environments like Linux, macOS, and Windows, caches extracted binaries efficiently, and provides plugin support by default. The action ensures that the downloaded binaries are verified against SHA256SUMS to maintain integrity and reliability.
---


Version updated for **https://github.com/cutver/setup** to version **v1.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-cutver) to find the latest changes.

## Action Summary

This GitHub Action automates the process of downloading and verifying the Cutver CLI tool, which includes both `cutver` and its MCP binary for version 1.0+ releases. It supports cross-platform environments like Linux, macOS, and Windows, caches extracted binaries efficiently, and provides plugin support by default. The action ensures that the downloaded binaries are verified against SHA256SUMS to maintain integrity and reliability.

## What's Changed

# cutver/setup 1.5.0 | SemVer ranges, plugin restore, and Cosign verification

2026-12-29 | Compatible with Cutver v2.4.0

`cutver/setup 1.5.0` adds SemVer range resolution with authenticated release downloads, opt-in `cutver plugin restore`, binary path outputs (`cutver-path` and `cutver-mcp-path`), and opt-in Sigstore Cosign verification for `SHA256SUMS`. Every new input defaults to its previous behavior, so existing workflows pinning `cutver/setup@v1` require no changes.

## At a glance

| Area | Change | Action required | Ref |
| --- | --- | --- | --- |
| Version resolution | Accepts SemVer ranges (`2`, `2.x`, `2.3`, `2.3.x`, `^2.3`, `^2.3.0`), authenticates requests, and logs in English | no | [#19](https://github.com/cutver/setup/pull/19) |
| Plugins and outputs | Adds `restore-plugins` input plus `cutver-path` and `cutver-mcp-path` outputs | no | [#20](https://github.com/cutver/setup/pull/20) |
| Supply-chain security | Adds opt-in `verify-signature` for `SHA256SUMS.bundle` via `cosign verify-blob` | no | [#21](https://github.com/cutver/setup/pull/21) |
| Branding | Aligns README mark and badges with Larimar palette | no | [#14](https://github.com/cutver/setup/pull/14) |

> [!NOTE]
> *Action required*: no. All new inputs (`restore-plugins`, `verify-signature`) default to `"false"`, and `installed-version` keeps its existing contract.

## Version resolution and authenticated downloads

Workflows can now pin major, minor, or caret ranges instead of exact versions ([#19](https://github.com/cutver/setup/pull/19)). Release API lookups and asset downloads forward `github-token` to avoid unauthenticated GitHub rate limits, and action logs are standardized in English.

```yaml
- uses: cutver/setup@v1
  with:
    version: "^2.4"
    github-token: ${{ github.token }}
```

## Plugin restoration and binary path outputs

Setting `restore-plugins: "true"` runs `cutver plugin restore` after installing the binaries, forwarding `github-token` as `GITHUB_TOKEN` when present ([#20](https://github.com/cutver/setup/pull/20)). The action also exposes `cutver-path` and `cutver-mcp-path` outputs (`cutver-mcp-path` is empty when absent on older releases).

## Opt-in Cosign bundle verification

Setting `verify-signature: "true"` (together with `verify-checksum: "true"` and `cosign` available on `PATH`) verifies `SHA256SUMS` against the release `SHA256SUMS.bundle` via `cosign verify-blob` before archive extraction ([#21](https://github.com/cutver/setup/pull/21)).

```yaml
- uses: sigstore/cosign-installer@v3
- uses: cutver/setup@v1
  with:
    verify-signature: "true"
    restore-plugins: "true"
```

## Other changes

- Updated README insignia SVGs and badges to match the Larimar palette ([#14](https://github.com/cutver/setup/pull/14)).

## What this release does not include

- Enabling `verify-signature` by default. Callers must install `cosign` and opt in explicitly.
- Changing the `installed-version` output format or breaking existing `cutver/setup@v1` inputs.

<details>
<summary>Verification boundary</summary>

- Verified from source: `action.yml` input/output names (`version`, `github-token`, `verify-checksum`, `verify-signature`, `restore-plugins`, `installed-version`, `cutver-path`, `cutver-mcp-path`) and merged PR metadata for `#14`, `#19`, `#20`, `#21`.
- Verified in CI: unit tests, typecheck, and bundled `dist/index.js` builds passed on each merged PR.
- Not verified in this notes commit: end-to-end Cosign verification against `v2.4.0` from a third-party consumer workflow (runs on demand once opted in).

</details>
