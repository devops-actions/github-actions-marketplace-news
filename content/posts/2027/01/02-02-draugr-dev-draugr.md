---
title: "Draugr Security Scan"
date: 2027-01-02 02:52:24 +00:00
tags:
  - "draugr-dev"
  - GitHub Actions
draft: false
repo: "https://github.com/draugr-dev/draugr"
marketplace: "https://github.com/marketplace/actions/draugr-security-scan"
version: "v0.211.1"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Draugr is a tool that automates the scanning of security findings from various sources, including SAST, SCA, secrets, IaC, and containers. It helps in identifying vulnerabilities across different scanners by prioritizing them based on their exposure, criticality, exploitability, and reachability. The action fetches and installs the necessary scanners, runs a scan on a repository, and provides a concise list of findings that need to be addressed first."
---


Version updated for **https://github.com/draugr-dev/draugr** to version **v0.211.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/draugr-security-scan) to find the latest changes.

## Action Summary

Draugr is a tool that automates the scanning of security findings from various sources, including SAST, SCA, secrets, IaC, and containers. It helps in identifying vulnerabilities across different scanners by prioritizing them based on their exposure, criticality, exploitability, and reachability. The action fetches and installs the necessary scanners, runs a scan on a repository, and provides a concise list of findings that need to be addressed first.

## What's Changed


### Fixed

- **A checkout another user owns now fails a gate on `uncommitted-files`.** Newer Git clones such a repository and refuses to list its uncommitted files, so the gate passed as though there were none. The caveat now says they were not counted and names Git's `safe.directory` setting, and `draugr doctor` reports the repository as readable, as the scan does (https://github.com/draugr-dev/draugr/issues/2991).

- **A fragment named by a fetched fragment is reported with its repository and commit.** `--evidence`, `report.json` and `draugr validate --resolved` named it by a temporary folder that changed on every run, so a committed resolved descriptor never matched. A fetched fragment that names a file outside its own repository is now refused.

- **A scan says when Git refuses a repository another user owns.** The targets table ended on Git's "Could not read from remote repository". It now names the folder to add to Git's `safe.directory`, and `draugr doctor` reports the repository as unreadable instead of resolved.

- **A subfolder of a checkout another user owns can be scanned.** `draugr scan services/payments` failed with `repository does not exist` where Git clones another user's checkout. Where Git refuses, the targets table now names the folder to add to `safe.directory` (https://github.com/draugr-dev/draugr/issues/3008).

- **A supplier's VEX statement is no longer listed as unmatched when you excluded the finding yourself.** A statement naming the right vulnerability and package was listed under **Unmatched** when `config.exclude` already covered the finding. Your own reason still stands on it.

- **An error in a fragment from another repository names the repository, commit and path.** It named the temporary folder the repository was cloned into, which is gone when the command ends.

- **The MCP tool `diff_reports` gives the verdict `draugr diff` gives.** With `failOnNew`, it now fails a change that turns off a control, adds an ignore file or excludes its own gated finding. It also fails when a scanner could not run. It gives the `reason`, and no longer counts findings nobody looked for as fixed.

- **`draugr controls` shows the key that turns on a scanner whose name has a hyphen.** It listed `mend-sca` and the descriptor takes `mendSca`. `--options` gives the key beside each name (https://github.com/draugr-dev/draugr/issues/2975).

- **`draugr doctor` checks the feeds a descriptor reads.** It lists KEV, EPSS, the OSV.dev advisories and the Go vulnerability database with the date each was downloaded. It fails where the scan would fail for a feed that is missing or too old, and names the `draugr feeds update` command to run.

- **`draugr scan` says the gate passed when only publishing failed.** The error starts with `the gate passed, but publishing failed`, as it does for `draugr diff --publish`, so a failed delivery no longer reads like a failed gate.

- **The reason a target was not reached is shown in full.** The console, HTML and markdown reports no longer cut it off, so you can read what to do, which often comes last. A missing copy of `config.exploitability.advisories` no longer suggests a file path, which the key does not take.

- **Guide commands match what Draugr writes.** The command that checks `descriptor.digest` now matches it, and the one naming what failed prints the band under the default gate. The converter guide says a finding needs `ecosystem` or `purl` to merge with another scanner's copy.

- **Images signed by different identities no longer share a row.** With `unmatched: warn` or `fail`, a console row named the signer of its first image for every image it counted, unsigned ones included, so a reader could declare the wrong signer. Images now share a row only where the signer is the same, and the row counts images.

- **Infrastructure findings name a folder as the repository does.** A finding in `a b/Dockerfile` printed `a%20b/Dockerfile`, so `config.exclude` with `a b/` missed it. An exclusion written with the encoded path keeps working. A folder whose name is no valid URL, such as `50%`, no longer stops the `iac` control.

- **JUnit counts the findings a priority band hid, beside the ones it lists.** `--artifact-min-priority` now says when the run writes no file it can filter. Its help and the reference name the files it filters, and say that only the SARIF files record the band.

- **The console shows who signed an image no signer covers.** The identity `provenance-not-covered` found was cut off. It now has a line of its own, split into the `repository`, `workflow` and `ref` a GitHub signer takes (https://github.com/draugr-dev/draugr/issues/2976).

- **The container guide's scan ranks by what is being exploited.** Its command now passes `--kev cache --epss cache`. The image already fetched both feeds, but a scan reads them only when a flag or the descriptor asks. Add the flags to your own command to get [the same ranking](https://draugr.dev/docs/latest/guides/docker/).

- **The Docker recipe scans a checkout any user owns.** Each control that reads the repository ended in ERROR unless user 1000 owned it. Build the image again to pick this up.

- **The guides say what a published fragment can hold.** A fragment takes a VEX source under a component's `vex:`, not under `config.vexSources`. A relative `repositories` url in a fetched fragment is looked for where Draugr runs, and [the fragments guide](https://draugr.dev/docs/latest/guides/saga-fragments/) shows the form that works for every project that pulls it in.

- **The reachability line says where an analyzer failed, and why.** With Go not installed, it reads `failed: govulncheck needs Go`. `no go.mod found` is printed for a component only when none of its repositories or scopes has one.

- **The TSV agrees with the report it came from.** `Severity` in `findings.tsv` is the severity the HTML report shows, so a flaw raised by KEV or EPSS sorts where it ranks. Two columns at the end hold the scanner's own rating and what moved the finding.

- **The VEX document keeps its `@id` while its author and statements are the same.** A later scan of an unchanged commit wrote a new one, so a consumer caching by `@id` read each scan as a new document. `timestamp` is still the time of the scan, and [the VEX guide](https://draugr.dev/docs/latest/guides/vex/) shows how to diff a committed copy.

### Security

- **A supplier's VEX statement with no package `@id` no longer excuses a flaw in every package.** Affected: 0.100.0 to 0.211.0, where a subcomponent, or a product without subcomponents, has no `@id`. Scan `main` again: each such statement is listed under **Unmatched**, and its flaw's findings count. Ask the supplier to put the package URL in `@id`.

- **A change can no longer pass the gate by excluding a new copy of a flaw the base already has.** Affected: 0.189.0 to 0.211.0, `draugr diff` and `draugr scan --base`, where the new copy is in another file. Check merged pull requests that added both an exclusion and a dependency. Such copies now count as new, under **accepted**.



