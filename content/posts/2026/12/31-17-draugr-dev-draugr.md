---
title: Draugr Security Scan
date: 2026-12-31 17:45:43 +00:00
tags:
  - draugr-dev
  - GitHub Actions
draft: false
repo: https://github.com/draugr-dev/draugr
marketplace: https://github.com/marketplace/actions/draugr-security-scan
version: v0.209.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Draugr is an open-source security scanning tool that automates the process of identifying and ranking security vulnerabilities across various types of applications, including SAST (Static Application Security Testing), SCA (Software Composition Analysis), secrets, Infrastructure as Code (IaC), and container images. It aggregates findings from multiple scanners into a single list prioritized by exposure, criticality, exploitability, and, for Go, reachability. Draugr simplifies the security scanning workflow by providing a comprehensive, one-stop solution that is self-hosted and open-source, with no third-party data exchange unless specified.
---


Version updated for **https://github.com/draugr-dev/draugr** to version **v0.209.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/draugr-security-scan) to find the latest changes.

## Action Summary

Draugr is an open-source security scanning tool that automates the process of identifying and ranking security vulnerabilities across various types of applications, including SAST (Static Application Security Testing), SCA (Software Composition Analysis), secrets, Infrastructure as Code (IaC), and container images. It aggregates findings from multiple scanners into a single list prioritized by exposure, criticality, exploitability, and, for Go, reachability. Draugr simplifies the security scanning workflow by providing a comprehensive, one-stop solution that is self-hosted and open-source, with no third-party data exchange unless specified.

## What's Changed


### Added

- **Go findings in an image rank lower where no program in it contains the vulnerable function.** With `config.reachability.analyzers: [govulncheck]`, Draugr downloads the image layers that hold Go programs and reads their functions. `gosu` in the official database images is the common case. A stripped program changes nothing.

### Changed

- **A Dockerfile built on a distroless `nonroot` image is no longer told to add `USER`.** Its `DS-0002` finding names the base image and the user it sets, and is listed after the rest of its band. The band and the gate do not change. Reports carry the evidence as `baseUser`.

- **An entrypoint script that drops root inside its own functions is now recognized.** Where it prepares a volume or a group in one, then starts the application with `gosu` or `su-exec`, the `DS-0002` finding names the script instead of asking for `USER`, which can break it. The finding is listed after the rest of its band.

- **Semgrep findings from low-confidence rules now rank one level higher, so a gate that passed may fail.** Low confidence means the tool could not tell, so it no longer lowers a finding. Across 82 open-source services this gave 10% more P1 findings, nearly all from `path-join-resolve-traversal`. Audit rules still rank lower. Imported Bandit findings change too (https://github.com/draugr-dev/draugr/issues/2891).

### Fixed

- **Beside a higher score, a Debian `low` now reads `Debian marks this flaw unimportant or low`.** Trivy reports both words as low. Debian uses `unimportant` for a flaw that does not affect its package, or is no problem in practice.

- **A finding in several Dockerfiles names the one most likely to ship.** The row named `Dockerfile.e2e` when `Dockerfile` had the same problem. The plain name now comes first, and a Dockerfile or Compose file named for CI or tests comes last. Priorities are unchanged.

- **A Go finding is `reachable` only where the advisory says where the flaw is.** Some advisories name the module and no function in it, and any use of the module showed as a call path to the flaw. Those findings now say `module used, the advisory names no function`. Their priority is unchanged.

- **A Semgrep finding hidden by a `nosemgrep` comment keeps its rating.** Where comments hid every result of a rule, Draugr rated them on the rule's level alone, so a medium or a critical finding read as high in `draugr diff` and the pull-request comment. It now has the severity and priority it has without the comment.

- **The report says when a Go package that does not compile missed gosec's data-flow checks, which trace input through code.** Uncommitted generated code is a common cause. An `unread-files` caveat names the file and the error, and counts the packages affected. Where `config.gate.failOnCaveats` lists `unread-files`, a run that passed may now fail.

- **A passing scan says how many files it did not check in full.** The verdict reads, for example, `Partial: 1 file unread · 12 files not fully traced.` `draugr diff` and the pull-request comment name the control. Large pictures, fonts and other files with no code are not counted. `CAVEATS` now shows each reason whole.

- **A long property in a `pom.xml` no longer expands without limit.** Draugr resolves a dependency's name, version or scope only up to 1,024 bytes, so a value repeated many times cannot use up memory. A longer one is left unresolved, as an undefined property is.

- **The ERRORS table says when a scanner crashed.** Its Why column now reads, for example, `crashed: fatal error: fault (SIGSEGV: segmentation violation)`, where it showed only `segmentation violation)`.

- **The report names who last changed an exclusion, whichever field they edited.** `--evidence`, `report.json` and the HTML report followed the entry's first line only, so extending or deleting `expires` kept an earlier commit's name and date. They now name the last commit to change any field, or to delete one.

- **Two scans started together no longer break each other after a Grype upgrade.** The first scan by a new Grype rewrites its vulnerability database, and a second one started then failed with `bad db checksum`. Draugr now locks that cache while it is rewritten, so the second scan waits.

- **Two scans started together on an empty Trivy cache both finish.** Draugr locks the cache while it downloads the vulnerability database and the checks bundle, so a second scan by the same user waits for the first download. Before, Trivy could open a half-written database and crash.

### Security

- **A scanned repository's `.gitleaks.toml` can only extend a file in that repository.** Up to 0.208.1, `path` under `[extend]` could name any file on the scanning machine, and the error could show whether it exists. Check yours for one outside the repository: the built-in rules replace such a ruleset, so findings its allowlist hid return. Name shared rules with `secrets.gitleaks.config`.



