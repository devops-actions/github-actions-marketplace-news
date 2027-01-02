---
title: "Spiderlint Site Audit"
date: 2027-01-02 01:25:27 +00:00
tags:
  - "damian-buho"
  - GitHub Actions
draft: false
repo: "https://github.com/damian-buho/spiderlint"
marketplace: "https://github.com/marketplace/actions/spiderlint-site-audit"
version: "0.157.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Spiderlint is a Node.js tool that automates the crawling and analysis of websites. It collects data about each page, including HTML content, headers, TLS information, and sizes, and checks it against predefined rulesets grouped by URL patterns. The main purpose of Spiderlint is to help web developers ensure their websites meet accessibility standards and are free from common security vulnerabilities."
---


Version updated for **https://github.com/damian-buho/spiderlint** to version **0.157.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/spiderlint-site-audit) to find the latest changes.

## Action Summary

Spiderlint is a Node.js tool that automates the crawling and analysis of websites. It collects data about each page, including HTML content, headers, TLS information, and sizes, and checks it against predefined rulesets grouped by URL patterns. The main purpose of Spiderlint is to help web developers ensure their websites meet accessibility standards and are free from common security vulnerabilities.

## What's Changed

12 commits, 1 contributor, 1 day since 0.156.4.

## Features

- **tls:** add tls/key/deprecated rule warning on P-256 certificates (35bc553)

## Bug fixes

- **deps:** bump eslint-config-prettier 10.3.0 (2b7ab95)
- **deps:** bump bullmq 6.9.13 (45079bb)
- **deps:** bump hono 5.0.8 (145ec5c)
- **deps:** refresh overrides (35f5e7a)
- **i18n:** add es/uk translations for tls/key/deprecated message (f8de2d8)

<!-- pf-bridge release-notes forge -->

## Installation

### Container image

Pull the published container image:

```sh
docker pull ghcr.io/damian-buho/spiderlint:0.157.0
alias spiderlint='docker run --rm --user "$(id -u):$(id -g)" --group-add 0 --volume "$PWD:/app/ws" --workdir /app/ws ghcr.io/damian-buho/spiderlint:0.157.0 spiderlint'
```

This release also publishes the `0.157` and `0` tags — pull the precision you want to pin.

Then run it as if it were installed — the alias runs every example as written against the current directory:

```sh
spiderlint --help
```

### npm package

Install the command globally:

```sh
npm install --global spiderlint
```

Needs Node.js >=26.

## Usage

Run it as a step in a GitHub Actions workflow:

```yaml
- uses: damian-buho/spiderlint@0.157.0
```

The action takes these inputs:

| Input | Default | Description |
| --- | --- | --- |
| `urls` | | Newline-separated seed URLs. Empty takes the targets from the config file. |
| `config_file` | | Projectfile or plain YAML carrying the org.spiderlint subtree, relative to the workspace. |
| `site` | | One org.spiderlint.sites name to audit; a config declaring several needs one step per site. |
| `rules` | | Comma-separated rulesets replacing every group’s rules (e.g. recommended,axe). |
| `args` | | More audit flags, one per line with its value after a space (e.g. --max-pages 200). |
| `fail_on` | `error` | Severity that fails the job: error \| warning \| info \| never |
| `upload_sarif` | `false` | Upload the SARIF report to code scanning; needs the security-events: write permission. |
| `cache` | `true` | Keep the crawl store in the forge cache, so an unchanged site is re-audited with 304s. |
| `version` | | Image tag to pull (e.g. latest, 1.2.3). Empty follows the action’s own version tag, else latest. |
| `image` | | Full image reference. Takes precedence over `version`. |


### spiderlint

```console
$ spiderlint --help
spiderlint
Site-wide linter for SEO tags, security headers, TLS and links
https://dbuho.me/project/spiderlint/

Usage: spiderlint <command> [domain…] [options]
A domain is example.com or a URL to start from; without a scheme, https:// is
assumed.

Check a site:
  audit [domain…]                 crawl a site, then lint it
  crawl [domain…]                 fetch pages into the store, lint nothing
  lint [domain…]                  lint the stored pages, with no network
  show-report [domain…]           print the stored report again, in any format

Inspect:
  show-facts <url>                fetch one page and print its facts
  export-facts [domain…]          print every stored page’s facts, no network
  list-groups [domain…]           count the pages in each URL group

Rules:
  list-rules [ruleset|id…]        list rules at the severity this config gives
  list-presets                    list the shipped rulesets and their groups
  explain-rule <rule>             show a rule’s facts, expectation and fix
  rules                           print the shipped rule catalog, or write one
                                  page per rule family
  rulesets                        print the shipped ruleset catalog, or write
                                  one page per ruleset

Cache:
  show-cache [domain…]            show the entries, bytes and age of each bucket
  purge-cache [bucket] [domain…]  delete a site’s cached entries
  warm-cache [domain…]            fetch robots.txt and sitemaps without crawling

Commands:
  help [command]                  show a command’s options and examples

Options:
  --config <path>                 settings file
                                  (default: projectfile.yaml)
                                  (env: SPIDERLINT_CONFIG)
  --site <names>                  only these org.spiderlint.sites, repeatable
                                  (default: all)
  --[no-]color                    force or disable color
                                  (default: auto, env: NO_COLOR, FORCE_COLOR)
  --[no-]progress                 status line on an interactive stderr
                                  (default: auto)
  --log-level <level>             trace, debug, info, warn, error or silent
                                  (default: warn, env: SPIDERLINT_LOG_LEVEL)
  -V, --version                   show the version
  -h, --help                      show this screen, or a command’s

Run spiderlint <command> --help for a command’s options and examples.

Exit codes:
  0  clean
  1  findings at or above --fail-on
  2  usage or config error
  3  nothing fetched, or an --offline cache miss
  4  the run failed
  7  --output can’t be written
```

Examples and every command’s help are in [Usage](docs/USAGE.md).

## Image digests

A tag can move; a digest cannot. Pull this exact build:

```sh
docker pull ghcr.io/damian-buho/spiderlint@sha256:7b7a1184e0a2c571c328723ce4d4c966d02d355f92a9d66b8e0f4073cad37649
```

| Platform | Digest | Size |
| --- | --- | --- |
| linux/amd64 | `sha256:182b1d372f49090cb0212d521e3b867aebfe8eae91d55c39c2d2566b2ecef155` | 400.5 MB (+4.4 MB) |

Sizes are compressed layer bytes as stored in the registry.

## Verify

Check that what you downloaded is what this project published.

### Container image

The signature proves this project’s CI built and pushed the image; the attestation carries its software bill of materials.

```sh
COSIGN_KEY=https://kiota.ch/damian-buho/metadata/raw/branch/main/keys/ci-cosign-key.pub
cosign verify --key "$COSIGN_KEY" --insecure-ignore-tlog=true ghcr.io/damian-buho/spiderlint@sha256:7b7a1184e0a2c571c328723ce4d4c966d02d355f92a9d66b8e0f4073cad37649
cosign verify-attestation --key "$COSIGN_KEY" --insecure-ignore-tlog=true --type cyclonedx ghcr.io/damian-buho/spiderlint@sha256:7b7a1184e0a2c571c328723ce4d4c966d02d355f92a9d66b8e0f4073cad37649
```

**Full changes:** https://github.com/damian-buho/spiderlint/compare/0.156.3...0.157.0

