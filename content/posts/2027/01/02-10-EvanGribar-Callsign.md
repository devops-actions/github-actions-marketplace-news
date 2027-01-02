---
title: "Callsign for GitHub"
date: 2027-01-02 10:36:05 +00:00
tags:
  - "EvanGribar"
  - GitHub Actions
draft: false
repo: "https://github.com/EvanGribar/Callsign"
marketplace: "https://github.com/marketplace/actions/callsign-for-github"
version: "v1.1.0"
dependentsNumber: "1"
actionType: "Node"
nodeVersion: "24"
actionSummary: "Callsign automates the process of assigning error codes to issues in software projects, ensuring consistency and reducing manual maintenance. It supports multiple programming languages and integrates seamlessly with coding agents, automatically managing error codes as code changes occur. The action helps developers quickly locate and fix errors by providing direct access to the source files and lines where issues arise."
---


Version updated for **https://github.com/EvanGribar/Callsign** to version **v1.1.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/callsign-for-github) to find the latest changes.

## Action Summary

Callsign automates the process of assigning error codes to issues in software projects, ensuring consistency and reducing manual maintenance. It supports multiple programming languages and integrates seamlessly with coding agents, automatically managing error codes as code changes occur. The action helps developers quickly locate and fix errors by providing direct access to the source files and lines where issues arise.

## What's Changed

## Install

Run the one-command installer from your project directory (verifies SHA-256 hashes and runs `callsign setup`):

```bash
curl -fsSLO https://github.com/EvanGribar/Callsign/releases/download/v1.1.0/callsign-install.mjs
node callsign-install.mjs --namespace APP
rm callsign-install.mjs
```

Or install from npm (published via OIDC Trusted Publishing with provenance; always use the `@callsign-dev/` scope, never bare `callsign`):

```bash
npm install @callsign-dev/runtime@1.1.0
npm install --save-dev @callsign-dev/cli@1.1.0
```

Or install packages directly from this release:

```bash
# JavaScript / TypeScript
npm install https://github.com/EvanGribar/Callsign/releases/download/v1.1.0/callsign-runtime-1.1.0.tgz
npm install --save-dev https://github.com/EvanGribar/Callsign/releases/download/v1.1.0/callsign-cli-1.1.0.tgz

# Python
pip install https://github.com/EvanGribar/Callsign/releases/download/v1.1.0/callsign_runtime-1.1.0-py3-none-any.whl

# Go
go get github.com/EvanGribar/Callsign/runtimes/go/callsign@v1.1.0
```

`pnpm add` takes the same URLs. The lockfile pins each URL with an integrity hash. Verify downloads against `SHA256SUMS`, or check the signed build provenance: `gh attestation verify <file> --repo EvanGribar/Callsign`. CycloneDX SBOMs (`*.cdx.json`) are attached. See [Security](https://github.com/EvanGribar/Callsign/blob/v1.1.0/docs/security.md).

Coding agents: install the Callsign plugin (Claude Code or Codex) or skill and ask it to set Callsign up.
See the [README](https://github.com/EvanGribar/Callsign#readme).

### Features

* **init:** detect annotation-only languages from their manifests ([#375](https://github.com/EvanGribar/Callsign/issues/375)) ([683a6c0](https://github.com/EvanGribar/Callsign/commit/683a6c04c0b8e180319ee966fd035e72dfded9d2))
* **mcp:** add read-only callsign_list tool ([#377](https://github.com/EvanGribar/Callsign/issues/377)) ([bbebcfe](https://github.com/EvanGribar/Callsign/commit/bbebcfe7303e8f5c5fb19d82a83a186b4f3fa9f8))
* **release:** publish @callsign-dev/cli and @callsign-dev/runtime to npm via OIDC ([#379](https://github.com/EvanGribar/Callsign/issues/379)) ([7d2be2d](https://github.com/EvanGribar/Callsign/commit/7d2be2d8cd9fbb7660c7244097d103411b26baf0))
* **spec:** add JSON Schema for callsign inspect --json ([#378](https://github.com/EvanGribar/Callsign/issues/378)) ([173a08c](https://github.com/EvanGribar/Callsign/commit/173a08c179dc9de5665995783742b3abdc08c870))


### Bug Fixes

* **cli:** refresh duplicate diagnostics when an editor closes ([#373](https://github.com/EvanGribar/Callsign/issues/373)) ([f7177ea](https://github.com/EvanGribar/Callsign/commit/f7177ea8718e6650f13a1b15334a664db8b4baf8))
* **cli:** validate explicit workspace root namespaces ([#371](https://github.com/EvanGribar/Callsign/issues/371)) ([c8a1413](https://github.com/EvanGribar/Callsign/commit/c8a14131c8018d4942355e17db04df362509fab2))
* **installer:** rewrite npm lockfile specs from longest to shortest ([#374](https://github.com/EvanGribar/Callsign/issues/374)) ([fd37a12](https://github.com/EvanGribar/Callsign/commit/fd37a1269bc3704b88f3698b8e4f65424e521502))


### Performance Improvements

* **release:** minify the standalone CLI Action bundle ([#383](https://github.com/EvanGribar/Callsign/issues/383)) ([2663e1b](https://github.com/EvanGribar/Callsign/commit/2663e1b0549a3b487e3cd4954809f6c853406688))

## Contributors

- @EvanGribar

