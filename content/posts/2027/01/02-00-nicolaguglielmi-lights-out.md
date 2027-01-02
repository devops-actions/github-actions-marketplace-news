---
title: "lights-out gates"
date: 2027-01-02 00:14:37 +00:00
tags:
  - "nicolaguglielmi"
  - GitHub Actions
draft: false
repo: "https://github.com/nicolaguglielmi/lights-out"
marketplace: "https://github.com/marketplace/actions/lights-out-gates"
version: "v1.3.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action, lights-out, evaluates pull requests to ensure they meet specific safety and quality standards before merging into the main branch. It checks test failures, mutant deaths, and ensures no changes exceed allowed thresholds on the contract file. If any gate fails, it prevents the merge and rolls back the change, ensuring a safe transition from development to production."
---


Version updated for **https://github.com/nicolaguglielmi/lights-out** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lights-out-gates) to find the latest changes.

## Action Summary

This GitHub Action, lights-out, evaluates pull requests to ensure they meet specific safety and quality standards before merging into the main branch. It checks test failures, mutant deaths, and ensures no changes exceed allowed thresholds on the contract file. If any gate fails, it prevents the merge and rolls back the change, ensuring a safe transition from development to production.

## What's Changed

**lights-out 1.3.0** is about the first ten minutes: an Action that can start advisory, so a first trial turns no pull request red, `init` on Python repositories with no lockfile, a first test suite proposed as a ticket where there is none, and a site you can try before installing anything. It also fixes a leak of environment variables into the test command: read Security first if you run the gates on pull requests you do not trust. The workload contract stays frozen at schema `v1.0` ([ADR 0138](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/adr/0138-portfolio-federation-hook-and-contract-v1.md)): a contract written for 1.0.0 still passes.

### Install

```sh
uv tool install lights-out-gates==1.3.0
```

### Security

- **The test command gets only its own environment (M118).** Before 1.3.0, in the default `workbench` form, `TEST_CMD`, `SAST_CMD` and `MUTATION_CMD` ran with the gate's whole environment: the keys in a lights-out checkout's `.env`, and the model keys the `lights-out` wrapper passes on from your shell. From 0.8.0 to 1.2.0, a changed file whose name contained `$` could also make the image form put a variable of the gate's environment into the container. Now the command receives only the names a toolchain needs and never a credential-shaped one, and `$` is written literally. If you ran the gates on pull requests you do not trust with keys in `.env` or in your shell, rotate those keys ([ADR 0042](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/adr/0042-gates-anywhere-init-and-the-toolchain-contract.md#amendment-2026-12-30-m118-the-test-command-gets-only-its-own-environment), amendment 2026-12-30).

A test suite that read a variable of your shell or your CI job through the gates no longer sees it.

### What is new

- **The Action, advisory first (M110).** `fail-on: never` posts a NO-GO as a neutral check and leaves the job green; `comment: true` keeps one comment on the pull request up to date. The check's title carries the evidence: `GO: gates — risk low, eligible for auto-merge; mutation 1/1 killed (1.000 >= 0.900)`. `lights-out init --apply --ci github --commit` writes a whole workflow with the contract, and init prints a badge ([ADR 0152](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/adr/0152-the-action-people-adopt.md)).
- **Python without a lockfile (M113).** `pdm.lock` and `Pipfile.lock` are used as they are. With no lock, init resolves the manifest with uv into `resolved-requirements.txt` in the contract, and init, `doctor` and the deps gate say that lights-out resolved it. A change to what the manifest declares is a deps NO-GO until init runs again. A `requirements.txt` that includes another with `-r` is still refused ([ADR 0156](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/adr/0156-python-without-a-lockfile.md)).
- **A first test suite, proposed as a ticket (M108).** When no test runs, init writes a ticket that proposes a characterization suite. Nothing starts by itself, and the merge is yours; the baseline measured after it is what proves the suite. `./go demo-first-suite` shows it at L0 with a hand-written suite ([ADR 0154](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/adr/0154-a-first-suite-proposed-as-a-ticket.md)).
- **Overlapping tickets wait under the parallel fleet (M109).** With `--workers 2`, two tickets on the same files assigned at the same moment both went ahead. Now a ticket holds its files from the moment it is admitted, and the other waits ([ADR 0151](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/adr/0151-two-disjoint-tickets-that-break-main-measured-first.md)).
- **The Gemini CLI extension installs from this repository (M114).** This release carries it as its one asset: `gemini extensions install https://github.com/nicolaguglielmi/lights-out` ([ADR 0155](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/adr/0155-the-catalogs.md)).
- **A new front door (M111, M115).** The README and [the site](https://nicolaguglielmi.github.io/lights-out/) open on a replay of a real `./go demo` run, then one command to try the gates on your repository.

### Measured

- **29 merged pull requests written by coding agents (M112),** replayed on pinned commits with the published 1.2.0 and no model. 6 could be judged: init stopped on 14 and the suite failed in our container on 9. Test-weakening refused 2 of 15; test-proof and mutation refused none. It judges neither the agents nor the projects. [The board](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/scoreboard/agent-prs.md) has every pull request ([ADR 0153](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/adr/0153-what-the-gates-say-about-agent-pull-requests.md)).

### Built on other people's work

- **[GoogleCloudPlatform/sre-plugin](https://github.com/GoogleCloudPlatform/sre-plugin)** (Apache-2.0), whose two skills, by Riccardo Carlesso (program lead) and the plugin's contributors, guide the read-only incident investigation on Google Cloud, `./go investigate`, in lights-out since 1.1.0. They are copied unmodified and pinned by commit ([how it works](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/production.md#8-an-investigation-on-google-cloud-opt-in)).
- **[mattpocock/skills](https://github.com/mattpocock/skills)**, whose `tdd` skill the coding roles can carry, off by default.
- **[naw103/foremerge](https://github.com/naw103/foremerge)** (Apache-2.0), whose idea of declared scopes started the measurement behind M109.

### Not done at this release

- **OpenAI and Z.ai** for M24: not run, there is no key.
- **The end-to-end on GitHub** ([ADR 0043](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/adr/0043-github-code-host-and-attached-release.md) §5) has not happened.
- **The GCP investigation against a real project** (ADR 0141): proven against a scripted model and a stand-in `gcloud` only.
- **The first-suite ticket written by a live model** (M108): only the hand-written suite has run.
- **Several services in one repository** are the most common reason init stopped in the study, and are not solved here.

Everything in 1.2.0 is described in the [1.2.0 notes](https://github.com/nicolaguglielmi/lights-out/blob/v1.3.0/docs/releases/v1.2.0.md).

**Images**, amd64 and arm64, signed keyless with Sigstore by this repository's `package.yml` at the tag:

- `ghcr.io/nicolaguglielmi/lights-out-gates:1.3.0`, by digest `ghcr.io/nicolaguglielmi/lights-out-gates@sha256:fd2644cb67be356883aca006db8f1336e930d3f362cff8e5e683d67e9b67385f`
- `ghcr.io/nicolaguglielmi/lights-out:1.3.0`, by digest `ghcr.io/nicolaguglielmi/lights-out@sha256:4b53b3eef8815a9dfcff5d12aa47ab5413920650ae2d623f53bc70830584abbf`

```sh
cosign verify ghcr.io/nicolaguglielmi/lights-out-gates@sha256:fd2644cb67be356883aca006db8f1336e930d3f362cff8e5e683d67e9b67385f \
  --certificate-identity-regexp '^https://github.com/nicolaguglielmi/lights-out/.github/workflows/package.yml@refs/tags/v' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
cosign verify ghcr.io/nicolaguglielmi/lights-out@sha256:4b53b3eef8815a9dfcff5d12aa47ab5413920650ae2d623f53bc70830584abbf \
  --certificate-identity-regexp '^https://github.com/nicolaguglielmi/lights-out/.github/workflows/package.yml@refs/tags/v' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

**One install on PyPI**, [lights-out-gates 1.3.0](https://pypi.org/project/lights-out-gates/1.3.0/), uploaded by trusted publishing: `uv tool install lights-out-gates==1.3.0` puts both `lights-out` (the container wrapper) and `lights-out-gates` on your PATH (or run the light tier without installing via `uvx lights-out-gates@1.3.0 --light`).

**The two standalone Actions**, at the same version:

- [`nicolaguglielmi/test-proof@v1.3.0`](https://github.com/nicolaguglielmi/test-proof/releases/tag/v1.3.0)
- [`nicolaguglielmi/test-integrity@v1.3.0`](https://github.com/nicolaguglielmi/test-integrity/releases/tag/v1.3.0)

Apache-2.0.

