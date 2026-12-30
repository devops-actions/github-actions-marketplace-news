---
title: Spiderlint Site Audit
date: 2026-12-30 00:16:17 +00:00
tags:
  - damian-buho
  - GitHub Actions
draft: false
repo: https://github.com/damian-buho/spiderlint
marketplace: https://github.com/marketplace/actions/spiderlint-site-audit
version: 0.156.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of scanning a website using Spiderlint, a tool that crawls pages and collects information about each request. It helps identify issues such as missing headings or broken links by analyzing HTML, headers, TLS, and other aspects of each site's content against predefined rulesets.
---


Version updated for **https://github.com/damian-buho/spiderlint** to version **0.156.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/spiderlint-site-audit) to find the latest changes.

## Action Summary

This GitHub Action automates the process of scanning a website using Spiderlint, a tool that crawls pages and collects information about each request. It helps identify issues such as missing headings or broken links by analyzing HTML, headers, TLS, and other aspects of each site's content against predefined rulesets.

## What's Changed

10 commits, 1 contributor, 4 days since 0.156.2.

## Bug fixes

- **deps:** bump @hono/node-server 2.2.0 (a8aead7)
- **deps:** bump bullmq 6.9.2 (97bc12c)
- **deps:** bump eslint-plugin-import-x 4.20.5 (8ac2313)
- **deps:** bump typescript-eslint 8.79.0 (cce74e4)
- **deps:** bump hono 5.0.6 (4ba916a)
- **deps:** bump bullmq 6.9.7 (2e82419)
- **deps:** bump ajv 8.21.0 (c7bce63)
- **deps:** bump marked 18.4.5 (ca02133)
- **deps:** bump socks-proxy-agent 10.1.1 (fbc1ce1)
- **deps:** bump structured-headers 2.1.2 (0ba80eb)

<!-- pf-bridge release-notes forge -->

## Installation

```sh
alias spiderlint='docker run --rm --user "$(id -u):$(id -g)" --group-add 0 --volume "$PWD:/app/ws" --workdir /app/ws ghcr.io/damian-buho/spiderlint:0.156.3 spiderlint'
```

Then run it as if it were installed — the alias runs every example as written against the current directory:

```sh
spiderlint --help
```

Install the command globally:

```sh
npm install --global spiderlint
```

Needs Node.js >=26.

## Usage

Run it as a step in a GitHub Actions workflow:

```yaml
- uses: damian-buho/spiderlint@0.156.3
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
docker pull ghcr.io/damian-buho/spiderlint@sha256:311adee19ecac94c483b86297845b2ab0f180b8e10686ef45057b4f148c11c6e
```

| Platform | Digest | Size |
| --- | --- | --- |
| linux/amd64 | `sha256:77cfac9650b4a056fed18cc1fb5bb2f46d47cde879244d50da0305ec72d0737d` | 396.1 MB (+0.3 MB) |

Sizes are compressed layer bytes as stored in the registry.

## Verify

Check that what you downloaded is what this project published.

### Container image

The signature proves this project’s CI built and pushed the image; the attestation carries its software bill of materials.

```sh
COSIGN_KEY=https://kiota.ch/damian-buho/metadata/raw/branch/main/keys/ci-cosign-key.pub
cosign verify --key "$COSIGN_KEY" --insecure-ignore-tlog=true ghcr.io/damian-buho/spiderlint@sha256:311adee19ecac94c483b86297845b2ab0f180b8e10686ef45057b4f148c11c6e
cosign verify-attestation --key "$COSIGN_KEY" --insecure-ignore-tlog=true --type cyclonedx ghcr.io/damian-buho/spiderlint@sha256:311adee19ecac94c483b86297845b2ab0f180b8e10686ef45057b4f148c11c6e
```

**Full changes:** https://github.com/damian-buho/spiderlint/compare/0.156.2...0.156.3

