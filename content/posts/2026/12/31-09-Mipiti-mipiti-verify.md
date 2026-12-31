---
title: Mipiti Verify
date: 2026-12-31 09:47:57 +00:00
tags:
  - Mipiti
  - GitHub Actions
draft: false
repo: https://github.com/Mipiti/mipiti-verify
marketplace: https://github.com/marketplace/actions/mipiti-verify
version: v0.68.0
dependentsNumber: "0"
actionType: Docker
actionSummary: |
  Mipiti-verify automates CI verification of Mipiti threat model assertions by using AI models to analyze them. It helps ensure that security controls never drift by comparing current model outputs with previous runs, and provides details on code citations and decisions cited in the analysis.
---


Version updated for **https://github.com/Mipiti/mipiti-verify** to version **v0.68.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mipiti-verify) to find the latest changes.

## Action Summary

Mipiti-verify automates CI verification of Mipiti threat model assertions by using AI models to analyze them. It helps ensure that security controls never drift by comparing current model outputs with previous runs, and provides details on code citations and decisions cited in the analysis.

## What's Changed


### Added

- **Added:** `function_gated`, an assertion that one named function gives nothing and does nothing you did not list until its check has passed. It reads 11 languages. Submitting it needs the `mipiti-mcp` release that adds the type. (#534)
- **Added:** `sink_default_deny` judges the values a signal or a port is given in Verilog, SystemVerilog and VHDL. Declare it by its plain name with kind `assign`. (#534)
- **Added:** `mipiti-verify sites` lists the flagged calls of an assertion as exceptions to review. (#534)
- **Added:** `--scope-max-total-mib`, `--scope-max-files` and `--scope-max-file-mib`, also as inputs of the action. (#534)
- **Added:** `mipiti-verify parsers install` and `parsers check`. (#534)

### Changed

- Bump actions/create-github-app-token from 3.4.0 to 3.5.0 in the github-actions group (#530)
- **Breaking:** the `site` of an `allowlist` entry is what `mipiti-verify sites` prints. An entry with a line number is refused: run `sites` and review the entry again. (#534)
- **Breaking:** in software, a place that is stored into is no longer accepted as a sink. Declare the function the value goes through. (#534)
- **Breaking:** `typed_boundary` refuses a scope that holds a hardware description, and `sink_default_deny` takes software and hardware in a scope each. (#534)
- **Changed:** the parsers for languages other than Python are installed with `mipiti-verify parsers install`, once per release, and checked by hash each time they are read. If you install the package yourself with the `ast` or `all` extra, run it after upgrading. The GitHub Action and the container image already hold them. (#534)
- **Changed:** a scope may hold 32 MiB of source by default, where it was 16. (#534)

### Fixed

- **Fixed:** `typed_boundary` and `sink_default_deny` find a call of a declared sink whatever it is called on, and flag its name handed on as a value or written as text. (#534)
- **Fixed:** they no longer take a name as a constant or a construction where something else may give it a value. An assertion that passed on such a name now fails until the value has a name of its own. (#534)
- **Fixed:** they judge an unpacked argument, and a keyword whose position the call does not show, wherever it may fill a guarded position. (#534)
- **Fixed:** a file whose compiler may read it otherwise than its text shows is refused. (#534)

### Docker Image

Pre-built image for faster CI (pulls cached image instead of building from source):

```yaml
- uses: docker://ghcr.io/mipiti/mipiti-verify:v0.68.0@sha256:8e6a669a5186ebf8fd09bd775c548547055c9a03e62a172e0dc7d4b7174a2cb2
```

Image: `ghcr.io/mipiti/mipiti-verify:v0.68.0`
Digest: `sha256:8e6a669a5186ebf8fd09bd775c548547055c9a03e62a172e0dc7d4b7174a2cb2`
