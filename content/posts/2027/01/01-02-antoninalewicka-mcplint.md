---
title: Run mcplint
date: 2027-01-01 02:15:32 +00:00
tags:
  - antoninalewicka
  - GitHub Actions
draft: false
repo: https://github.com/antoninalewicka/mcplint
marketplace: https://github.com/marketplace/actions/run-mcplint
version: v1.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  mcplint is a static security linter and pre-commit hook for checking MCP configuration files. It detects insecure configurations such as hardcoded credentials, unsafe filesystem paths, and vulnerable dependencies. The action supports JSON and JSONC formats and can output results in plain text, JSON, or SARIF 2.1.0 format.
---


Version updated for **https://github.com/antoninalewicka/mcplint** to version **v1.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/run-mcplint) to find the latest changes.

## Action Summary

mcplint is a static security linter and pre-commit hook for checking MCP configuration files. It detects insecure configurations such as hardcoded credentials, unsafe filesystem paths, and vulnerable dependencies. The action supports JSON and JSONC formats and can output results in plain text, JSON, or SARIF 2.1.0 format.

## What's Changed

## [1.3.0](https://github.com/antoninalewicka/mcplint/compare/v1.2.1...v1.3.0) (2026-12-30)


### Features

* **config:** add JSON Schema for .mcplint.yaml ([0f41745](https://github.com/antoninalewicka/mcplint/commit/0f417452154dccf89bfbe65dabbf84fb417e8fec))
* **rules:** add MCP014 rule for insecure mcp-remote TLS bypass and vulnerable versions ([8b17fa7](https://github.com/antoninalewicka/mcplint/commit/8b17fa7c3ce30378836d894641377547b4682914))
* **rules:** add MCP015 warning rule for wildcard network bind addresses ([b5511a8](https://github.com/antoninalewicka/mcplint/commit/b5511a805e1aaec3d276cb2054490c51183e662e))
* **rules:** add MCP016 warning rule for wildcard autoApprove and alwaysAllow lists ([adf22e5](https://github.com/antoninalewicka/mcplint/commit/adf22e51613ed3acd5e8f277c0a4732e1d7042ff))
* **rules:** add MCP017 for relative and repo-local executable paths ([6b363d5](https://github.com/antoninalewicka/mcplint/commit/6b363d56e4a21881d54308b505f6fd9c0f2d2207))
* **rules:** detect hardcoded secrets in CLI args flags in MCP003 ([cc91bf6](https://github.com/antoninalewicka/mcplint/commit/cc91bf6f80fe5b128b87f42fac3330a2c723cd23))
* **rules:** extend MCP001 to pnpm dlx, yarn dlx, pipx run, go run and deno run ([38a60c4](https://github.com/antoninalewicka/mcplint/commit/38a60c4ce15cb33dda208379f388c335123f36f6))
* **rules:** extend MCP009 to detect inline-exec flags in npx, node, python, ruby, perl and php ([41b5f83](https://github.com/antoninalewicka/mcplint/commit/41b5f8301d10e1ee37daacdda181d8bec9ffd38e))


### Bug Fixes

* **rules:** downgrade MCP011 to warning for local hosts and dev-default credentials ([ca874eb](https://github.com/antoninalewicka/mcplint/commit/ca874eb61e4edaebbe831454e355510275fc307e))
* **rules:** expand MCP003 false-positive filtering for placeholders, file paths and credential providers ([37d807a](https://github.com/antoninalewicka/mcplint/commit/37d807a3be2c17fbc2ed9a31a4ba40acf93ccfaa))
* **rules:** ignore *Path/*File/*Dir keys and flags in MCP003 ([326ae13](https://github.com/antoninalewicka/mcplint/commit/326ae135dc6f0c6e30c07bd3438eb72350791587))
* **rules:** lower MCP008 to info and skip known OAuth 2.1 and public docs hosts ([50ae99b](https://github.com/antoninalewicka/mcplint/commit/50ae99b7bc9bd5be3093b0457bb913e9d3ee5b03))
