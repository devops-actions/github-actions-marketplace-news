---
title: compose-lint
date: 2026-12-13 06:44:23 +00:00
tags:
  - tmatens
  - GitHub Actions
draft: false
repo: https://github.com/tmatens/compose-lint
marketplace: https://github.com/marketplace/actions/compose-lint
version: v1.11.1
dependentsNumber: "5"
actionType: Composite
actionSummary: |
  **compose-lint** is an automated Docker Compose security linter that identifies and fixes dangerous misconfigurations in `docker-compose.yml` files. It checks for privilege flaws, network exposure, supply-chain vulnerabilities, and file leaks. The action also automatically merges sibling files like `compose.override.yml`, fills environment variables, and follows includes/extends. Users can lint individual files or entire projects and receive a summary of findings along with explanations of each rule.
---


Version updated for **https://github.com/tmatens/compose-lint** to version **v1.11.1**.

- This action is used across all versions by **5** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/compose-lint) to find the latest changes.

## Action Summary

**compose-lint** is an automated Docker Compose security linter that identifies and fixes dangerous misconfigurations in `docker-compose.yml` files. It checks for privilege flaws, network exposure, supply-chain vulnerabilities, and file leaks. The action also automatically merges sibling files like `compose.override.yml`, fills environment variables, and follows includes/extends. Users can lint individual files or entire projects and receive a summary of findings along with explanations of each rule.

## What's Changed


### Changed

- **The packages in the published image are updated.** `docker/wolfi-runtime.lock` is now `sha256:d17ec863…`; its diff since the previous release lists each package that moved.

### Removed

- **The Docker image no longer carries an OpenVEX document.** Releases
  0.5.1 to 1.11.0 attested one to the image and attached it to the GitHub
  Release. At 1.11.0 it held six statements, all for pip, and none changed
  a scan result, because the image already has a pip release with every
  fix. Later releases have no document, so `cosign verify-attestation
  --type openvex` finds nothing on them. Older releases keep theirs. A
  finding left open is listed with its reason in
  [What a scan of the image reports](docs/verifying.md#what-a-scan-of-the-image-reports)
  ([ADR-046](docs/adr/046-remove-the-openvex-document.md), #1442).

### Fixed

- **A project's `.env` that is a link loop is named.** A `.env` that is a
  symbolic link to itself, or part of a loop of links, was read as if the
  project had no `.env`, and the run said nothing. Compose refuses to load
  such a project, so no deployed stack was graded wrongly. The run now prints
  a note naming the link. The exit code and the JSON and SARIF output are
  unchanged. A `.env` link whose target is missing, a looping `.env` beside
  an included file, and an override that is a link leading nowhere are all
  ignored by Compose and stay absent here
  ([What a run reads](docs/what-a-run-reads.md#a-sibling-env-is-read-because-compose-reads-it),
  #1399).


