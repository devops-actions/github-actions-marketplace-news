---
title: Envilder GitHub Action
date: 2027-01-01 09:41:25 +00:00
tags:
  - macalbert
  - GitHub Actions
draft: false
repo: https://github.com/macalbert/envilder
marketplace: https://github.com/marketplace/actions/envilder-github-action
version: v0.23.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Envilder provides a unified, versioned solution to manage environment variables across different environments and sources (AWS SSM or Azure Key Vault). It automates the process of resolving and mapping secret values based on a specified JSON file, eliminating the need for manual key management and ensuring consistency. The action supports local development, CI/CD pipelines, and runtime applications, simplifying the setup and maintenance of environment variables across various environments.
---


Version updated for **https://github.com/macalbert/envilder** to version **v0.23.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/envilder-github-action) to find the latest changes.

## Action Summary

Envilder provides a unified, versioned solution to manage environment variables across different environments and sources (AWS SSM or Azure Key Vault). It automates the process of resolving and mapping secret values based on a specified JSON file, eliminating the need for manual key management and ensuring consistency. The action supports local development, CI/CD pipelines, and runtime applications, simplifying the setup and maintenance of environment variables across various environments.

## What's Changed

## ✨ Added

- **Single-secret push asks for the value**: when `--value` is left out, `envilder --push --key=<NAME> --secret-path=<path>` asks for it on the terminal without showing what is typed, so the secret stays out of the shell history and the process list. An empty answer, a paste with several lines or Ctrl+C pushes nothing. Without an interactive terminal, or when the `CI` variable is set, the command fails as before instead of waiting. `--value` keeps working. [Guide](https://github.com/macalbert/envilder/blob/v0.23.0/docs/push-command.md#where-the-value-comes-from)

## 🔄 Changed

- **Shared rules in a Rust core**: the rules for map files, `.env` files, variable names, provider selection and the `exec` environment now live in one Rust core, which the package includes as WebAssembly. There is nothing else to install, and commands and options stay the same. The download grows from about 0.2 MB to 0.5 MB ([#746](https://github.com/macalbert/envilder/pull/746), [#748](https://github.com/macalbert/envilder/pull/748), [#749](https://github.com/macalbert/envilder/pull/749), [#750](https://github.com/macalbert/envilder/pull/750), [#752](https://github.com/macalbert/envilder/pull/752), [#753](https://github.com/macalbert/envilder/pull/753))
- **`envilder validate` always says where invalid JSON is**: the error gives the line and column unless the file is empty or only whitespace. Before, some errors had neither
- **Stricter JSON in map files**: numbers out of range such as `1e999`, incomplete Unicode escapes such as a lone `\ud800`, and more than 128 nested levels are now reported as invalid JSON by `envilder validate`

## 🛡️ Fixed

- **`envilder exec` forwards signals that arrive while the command is starting**: a `SIGTERM`, `SIGHUP` or `SIGINT` received at that moment ended Envilder and could leave the command running on its own. Envilder now forwards it, waits for the command and returns its exit code. As before, in an interactive terminal `SIGINT` is not forwarded, because Ctrl+C already reaches the command ([#772](https://github.com/macalbert/envilder/pull/772)). [Guide](https://github.com/macalbert/envilder/blob/v0.23.0/docs/exec-command.md#signals)

## 📦 Upgrade

```yaml
- uses: macalbert/envilder@v0.23.0
  with:
    map-file: envilder.json
    env-file: .env
```

```bash
npm install -g envilder@0.23.0
```

📖 **Getting started:** [envilder.com/docs/getting-started](https://envilder.com/docs/getting-started/?utm_source=github&utm_medium=release&utm_campaign=v0.23.0)

<details>
<summary>All changes in this release</summary>

* [Snyk] Upgrade @envilder/sdk from 1.2.0 to 1.2.1 by @macalbert in https://github.com/macalbert/envilder/pull/726
* docs: replace Mermaid diagrams with animated archify SVGs by @macalbert in https://github.com/macalbert/envilder/pull/737
* feat(website): refresh adoption numbers daily and show NuGet monthly by @macalbert in https://github.com/macalbert/envilder/pull/739
* docs: add text steps for the architecture sequence diagrams by @macalbert in https://github.com/macalbert/envilder/pull/738
* Bump the aws-sdk group with 4 updates by @dependabot[bot] in https://github.com/macalbert/envilder/pull/740
* build(deps): bump es-toolkit from 1.51.0 to 1.54.0 by @dependabot[bot] in https://github.com/macalbert/envilder/pull/743
* Bump AWSSDK.Signin and 3 others by @dependabot[bot] in https://github.com/macalbert/envilder/pull/745
* build(deps): bump the actions-minor-patch group across 2 directories with 4 updates by @dependabot[bot] in https://github.com/macalbert/envilder/pull/744
* refactor(core): validate the map file with a shared Rust core by @macalbert in https://github.com/macalbert/envilder/pull/746
* refactor(core): use the shared Rust core in pull, push and exec by @macalbert in https://github.com/macalbert/envilder/pull/748
* refactor(core): read and update the map file in the Rust core by @macalbert in https://github.com/macalbert/envilder/pull/749
* refactor(core): read and compare env files in the Rust core by @macalbert in https://github.com/macalbert/envilder/pull/750
* refactor(core): write env files in the Rust core by @macalbert in https://github.com/macalbert/envilder/pull/752
* refactor(core): move the remaining rules to the Rust core by @macalbert in https://github.com/macalbert/envilder/pull/753
* feat(cli): add a native command line with offline validation by @macalbert in https://github.com/macalbert/envilder/pull/751
* feat(cli): validate, pull and push secrets with AWS in the native CLI by @macalbert in https://github.com/macalbert/envilder/pull/755
* feat(cli): validate, pull and push secrets with Azure Key Vault in the native CLI by @macalbert in https://github.com/macalbert/envilder/pull/756
* feat(cli): run commands with secrets and renew expired sessions in the native CLI by @macalbert in https://github.com/macalbert/envilder/pull/757
* feat(cli): package the native CLI for npm without publishing it by @macalbert in https://github.com/macalbert/envilder/pull/754
* feat(website): show the narrated demo video on the home page by @macalbert in https://github.com/macalbert/envilder/pull/760
* chore(dx): define the repository layout and check it by @macalbert in https://github.com/macalbert/envilder/pull/759
* build(deps): bump minimatch from 11.0.19 to 11.0.31 by @dependabot[bot] in https://github.com/macalbert/envilder/pull/762
* feat(website): show the demo video in the language of the page by @macalbert in https://github.com/macalbert/envilder/pull/763
* build(deps): bump the node-minor-patch group across 1 directory with 16 updates by @dependabot[bot] in https://github.com/macalbert/envilder/pull/758
* build(deps): bump the node-minor-patch group across 3 directories with 16 updates by @dependabot[bot] in https://github.com/macalbert/envilder/pull/747
* feat(website): open the demo video from the hero by @macalbert in https://github.com/macalbert/envilder/pull/764
* feat(website): show the new demo videos by @macalbert in https://github.com/macalbert/envilder/pull/766
* refactor(core): move the Rust crates to src/core and src/cli by @macalbert in https://github.com/macalbert/envilder/pull/761
* feat(website): open the home page with the problem Envilder solves by @macalbert in https://github.com/macalbert/envilder/pull/765
* fix(cli): forward signals that reach the launcher during spawn by @macalbert in https://github.com/macalbert/envilder/pull/771
* fix(cli): forward signals that reach exec at startup by @macalbert in https://github.com/macalbert/envilder/pull/772
* feat(website): update the demo videos by @macalbert in https://github.com/macalbert/envilder/pull/770
* feat(cli): ask for the secret value when --value is left out by @macalbert in https://github.com/macalbert/envilder/pull/768
* chore(release): release CLI 0.23.0 by @macalbert in https://github.com/macalbert/envilder/pull/773

</details>

**Full Changelog**: https://github.com/macalbert/envilder/compare/v0.22.1...v0.23.0

