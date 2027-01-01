---
title: Setup Smurf
date: 2027-01-01 02:56:27 +00:00
tags:
  - clouddrove
  - GitHub Actions
draft: false
repo: https://github.com/clouddrove/smurf
marketplace: https://github.com/marketplace/actions/setup-smurf
version: v1.5.0
dependentsNumber: "7"
actionType: Composite
actionSummary: |
  Smurf is a CLI that provides a unified interface for Docker, Helm, Kubernetes, and Terraform, automating tasks such as building and pushing images to registries, installing and upgrading Helm releases, planning and applying Terraform configurations, and chaining the whole pipeline with a single `smurf deploy` command. It also includes AI-driven error diagnosis and can publish causes of failures directly to GitHub Actions job summaries, enhancing workflow visibility and ease of troubleshooting.
---


Version updated for **https://github.com/clouddrove/smurf** to version **v1.5.0**.

- This action is used across all versions by **7** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-smurf) to find the latest changes.

## Action Summary

Smurf is a CLI that provides a unified interface for Docker, Helm, Kubernetes, and Terraform, automating tasks such as building and pushing images to registries, installing and upgrading Helm releases, planning and applying Terraform configurations, and chaining the whole pipeline with a single `smurf deploy` command. It also includes AI-driven error diagnosis and can publish causes of failures directly to GitHub Actions job summaries, enhancing workflow visibility and ease of troubleshooting.

## What's Changed


<a name="v1.5.0"></a>
## [v1.5.0](https://github.com/clouddrove/smurf/compare/v1.4.1...v1.5.0) (2026-12-31)

### Build

* make the Docker image and the binary smaller ([#723](https://github.com/clouddrove/smurf/issues/723))
* **deps:** use version 2 of the AWS library and lint the whole codebase ([#703](https://github.com/clouddrove/smurf/issues/703))

### Docs

* date the changelog of v1.5.0 ([#739](https://github.com/clouddrove/smurf/issues/739))
* tell AI agents about saved plans, SOPS and Kustomize ([#730](https://github.com/clouddrove/smurf/issues/730))
* show how to handle several directories, services and comments ([#714](https://github.com/clouddrove/smurf/issues/714))
* prepare v1.5.0 and publish the docs for AI tools ([#692](https://github.com/clouddrove/smurf/issues/692))

### Feat

* add environments to smurf.yaml and plan several directories at once ([#691](https://github.com/clouddrove/smurf/issues/691))
* send failed changes and drift to Slack ([#728](https://github.com/clouddrove/smurf/issues/728))
* show a plan or a Helm diff as a comment on the pull request ([#713](https://github.com/clouddrove/smurf/issues/713))
* skip what did not change since a Git commit ([#699](https://github.com/clouddrove/smurf/issues/699))
* **deploy:** read the build settings from smurf.yaml ([#718](https://github.com/clouddrove/smurf/issues/718))
* **deploy:** show with --dry-run what would change ([#721](https://github.com/clouddrove/smurf/issues/721))
* **deploy:** deploy the pushed image by digest ([#735](https://github.com/clouddrove/smurf/issues/735))
* **deploy:** deploy several services with one command ([#712](https://github.com/clouddrove/smurf/issues/712))
* **deploy:** deploy services in the order they need ([#725](https://github.com/clouddrove/smurf/issues/725))
* **sdkr:** push to any registry with the saved Docker login ([#731](https://github.com/clouddrove/smurf/issues/731))
* **sdkr:** keep the build cache in a registry and use BuildKit by default ([#688](https://github.com/clouddrove/smurf/issues/688))
* **sdkr:** remove old images from a registry, except those in use ([#700](https://github.com/clouddrove/smurf/issues/700))
* **selm:** patch a chart with Kustomize ([#729](https://github.com/clouddrove/smurf/issues/729))
* **selm:** download the chart dependencies that are missing ([#720](https://github.com/clouddrove/smurf/issues/720))
* **selm:** upgrade sooner, and take turns with another deploy ([#732](https://github.com/clouddrove/smurf/issues/732))
* **selm:** warn about outdated CRDs, and update them on request ([#733](https://github.com/clouddrove/smurf/issues/733))
* **selm:** add --dry-run, and make CI logs easier to read ([#716](https://github.com/clouddrove/smurf/issues/716))
* **selm:** run the tests of a release ([#734](https://github.com/clouddrove/smurf/issues/734))
* **selm:** decrypt values files with SOPS ([#726](https://github.com/clouddrove/smurf/issues/726))
* **selm:** add diff to show what an upgrade would change ([#689](https://github.com/clouddrove/smurf/issues/689))
* **stf:** init, apply and destroy several directories in order ([#711](https://github.com/clouddrove/smurf/issues/711))
* **stf:** exit code for drift, and --lock-timeout ([#719](https://github.com/clouddrove/smurf/issues/719))
* **stf:** run OpenTofu instead of Terraform ([#724](https://github.com/clouddrove/smurf/issues/724))
* **stf:** save and apply the plans of several directories ([#727](https://github.com/clouddrove/smurf/issues/727))
* **stf:** warn about deleted directories ([#736](https://github.com/clouddrove/smurf/issues/736))

### Fix

* show the whole error line in red, and keep CI logs in order ([#717](https://github.com/clouddrove/smurf/issues/717))
* keep file contents out of errors and repair the action on more runners ([#698](https://github.com/clouddrove/smurf/issues/698))
* **sdkr:** build for platforms with a variant, and say each thing once ([#706](https://github.com/clouddrove/smurf/issues/706))
* **sdkr:** keep images that GitHub does not delete ([#722](https://github.com/clouddrove/smurf/issues/722))
* **sdkr:** push the image and to the registry the user named ([#696](https://github.com/clouddrove/smurf/issues/696))
* **selm:** roll back with --atomic when pods crash after the upgrade ([#737](https://github.com/clouddrove/smurf/issues/737))
* **selm:** act on the chosen cluster and only on objects of the release ([#694](https://github.com/clouddrove/smurf/issues/694))
* **selm:** do not call a crashing release healthy, and make status and failures readable ([#704](https://github.com/clouddrove/smurf/issues/704))
* **selm:** keep --set values out of debug logs, and install past foreign objects ([#707](https://github.com/clouddrove/smurf/issues/707))
* **selm:** judge a release by its workloads and match helm in more cases ([#697](https://github.com/clouddrove/smurf/issues/697))
* **selm:** lint before provision deploys, and test whole lifecycles ([#710](https://github.com/clouddrove/smurf/issues/710))
* **selm:** load only the requested chart from an OCI registry ([#693](https://github.com/clouddrove/smurf/issues/693))
* **stf:** report failures and hide sensitive values ([#695](https://github.com/clouddrove/smurf/issues/695))
* **stf:** do not print sensitive outputs ([#705](https://github.com/clouddrove/smurf/issues/705))

### Refactor

* split the last long functions, and let the linter reject new ones ([#708](https://github.com/clouddrove/smurf/issues/708))
* remove unused code and fix the old lint findings ([#702](https://github.com/clouddrove/smurf/issues/702))
* **sdkr:** split the rules of the cleanup into small functions ([#701](https://github.com/clouddrove/smurf/issues/701))

### Test

* simplify the test of the rollback ([#738](https://github.com/clouddrove/smurf/issues/738))
* split three long test functions ([#715](https://github.com/clouddrove/smurf/issues/715))


<a name="v1.4.1"></a>
## [v1.4.1](https://github.com/clouddrove/smurf/compare/v1.4.0...v1.4.1) (2026-12-31)

### Fix

* do not print secrets in output, show, provision and errors ([#709](https://github.com/clouddrove/smurf/issues/709))


<a name="v1.4.0"></a>
## [v1.4.0](https://github.com/clouddrove/smurf/compare/v1.3.0...v1.4.0) (2026-12-30)

### Build

* **deps:** bump go.opentelemetry.io/otel/exporters/otlp/otlpmetric/otlpmetricgrpc ([#682](https://github.com/clouddrove/smurf/issues/682))
* **deps:** bump the docs group in /docs/sm/docs with 3 updates ([#681](https://github.com/clouddrove/smurf/issues/681))
* **deps:** batch docs updates and group Dependabot PRs ([#680](https://github.com/clouddrove/smurf/issues/680))
* **deps:** batch dependency updates ([#670](https://github.com/clouddrove/smurf/issues/670))
* **deps:** bump the k8s group with 3 updates ([#650](https://github.com/clouddrove/smurf/issues/650))
* **deps:** batch dependency updates (12 Dependabot PRs) ([#655](https://github.com/clouddrove/smurf/issues/655))

### Docs

* add a tutorial with real output and prepare v1.4.0 ([#687](https://github.com/clouddrove/smurf/issues/687))
* add instructions for AI agents and update the README and llms.txt ([#684](https://github.com/clouddrove/smurf/issues/684))

### Feat

* move to Helm 4 and keep supporting Helm 3 releases ([#672](https://github.com/clouddrove/smurf/issues/672))
* support GitLab CI, CircleCI, Jenkins and other CI systems ([#671](https://github.com/clouddrove/smurf/issues/671))
* add a read-only MCP server for AI agents ([#661](https://github.com/clouddrove/smurf/issues/661))
* **sdkr:** report pushed digests to CI, and gate pipelines on scan results ([#679](https://github.com/clouddrove/smurf/issues/679))
* **selm:** add JSON output to upgrade and deploy ([#658](https://github.com/clouddrove/smurf/issues/658))
* **stf:** add JSON output to plan and drift ([#656](https://github.com/clouddrove/smurf/issues/656))

### Fix

* read image names of registries with a port correctly ([#686](https://github.com/clouddrove/smurf/issues/686))
* redact credentials in everything smurf publishes ([#659](https://github.com/clouddrove/smurf/issues/659))
* announce a deploy as successful only after its pods are ready ([#669](https://github.com/clouddrove/smurf/issues/669))
* restore the master build by reverting k8s.io 0.38 ([#662](https://github.com/clouddrove/smurf/issues/662))
* **sdkr:** honour .dockerignore in builds ([#657](https://github.com/clouddrove/smurf/issues/657))
* **selm:** preview the same values an upgrade deploys, and honour the Helm paths ([#674](https://github.com/clouddrove/smurf/issues/674))
* **selm:** stop provision upgrading twice and deploy ignoring its values file ([#660](https://github.com/clouddrove/smurf/issues/660))
* **selm:** fail lint on broken charts and name both causes of a denied image ([#685](https://github.com/clouddrove/smurf/issues/685))
* **stf:** keep plan files private, find files with --dir, and print errors once ([#683](https://github.com/clouddrove/smurf/issues/683))


<a name="v1.3.0"></a>
## [v1.3.0](https://github.com/clouddrove/smurf/compare/v1.2.1...v1.3.0) (2026-12-11)

### Build

* **deps:** batch dependency updates, Go 1.27.5, opt-in sdkr timeouts ([#638](https://github.com/clouddrove/smurf/issues/638))
* **deps:** bump actions/setup-go from 7.0.0 to 7.1.0 ([#622](https://github.com/clouddrove/smurf/issues/622))
* **deps:** bump docker/login-action from 4.7.0 to 4.8.0 ([#612](https://github.com/clouddrove/smurf/issues/612))
* **deps:** bump softprops/action-gh-release from 3.0.3 to 3.0.4 ([#611](https://github.com/clouddrove/smurf/issues/611))
* **deps:** bump helm/kind-action from 1.15.1 to 1.15.2 ([#610](https://github.com/clouddrove/smurf/issues/610))
* **deps:** bump mkdocs-material from 9.7.7 to 9.8.0 in /docs/sm/docs
* **deps:** bump follow-redirects ([#609](https://github.com/clouddrove/smurf/issues/609))
* **deps:** bump platformdirs from 4.13.5 to 4.14.0 in /docs/sm/docs ([#602](https://github.com/clouddrove/smurf/issues/602))
* **deps:** batch dependency updates and Go 1.27.3 ([#608](https://github.com/clouddrove/smurf/issues/608))
* **deps:** bump pymdown-extensions from 12.1 to 12.3 in /docs/sm/docs ([#590](https://github.com/clouddrove/smurf/issues/590))
* **deps:** bump platformdirs from 4.12.2 to 4.13.0 in /docs/sm/docs ([#589](https://github.com/clouddrove/smurf/issues/589))
* **deps:** bump markupsafe from 3.0.3 to 3.0.4 in /docs/sm/docs ([#587](https://github.com/clouddrove/smurf/issues/587))
* **deps:** bump backrefs from 8.0 to 8.1 in /docs/sm/docs ([#586](https://github.com/clouddrove/smurf/issues/586))
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity ([#592](https://github.com/clouddrove/smurf/issues/592))
* **deps:** bump helm.sh/helm/v3 from 3.22.0 to 3.22.1 ([#591](https://github.com/clouddrove/smurf/issues/591))
* **deps:** bump charset-normalizer in /docs/sm/docs ([#585](https://github.com/clouddrove/smurf/issues/585))
* **deps:** bump github.com/pterm/pterm from 0.12.83 to 0.12.84 ([#583](https://github.com/clouddrove/smurf/issues/583))
* **deps:** bump github.com/hashicorp/terraform-json ([#584](https://github.com/clouddrove/smurf/issues/584))
* **deps:** bump azure-pipelines-task-lib ([#588](https://github.com/clouddrove/smurf/issues/588))
* **deps:** bump actions/download-artifact from 8.0.1 to 8.0.2 ([#582](https://github.com/clouddrove/smurf/issues/582))
* **deps:** bump actions/upload-artifact from 7.0.1 to 7.0.2 ([#581](https://github.com/clouddrove/smurf/issues/581))
* **deps:** bump brace-expansion ([#578](https://github.com/clouddrove/smurf/issues/578))
* **deps:** bump the k8s group across 1 directory with 3 updates ([#567](https://github.com/clouddrove/smurf/issues/567))
* **deps:** bump github.com/sashabaranov/go-openai ([#572](https://github.com/clouddrove/smurf/issues/572))
* **deps:** bump helm/kind-action from 1.15.0 to 1.15.1 ([#576](https://github.com/clouddrove/smurf/issues/576))
* **deps:** bump Go to 1.27.2, golang.org/x/net to 0.61.0, golangci-lint to 2.14.0 ([#577](https://github.com/clouddrove/smurf/issues/577))
* **deps:** bump platformdirs from 4.11.11 to 4.12.2 in /docs/sm/docs ([#575](https://github.com/clouddrove/smurf/issues/575))
* **deps:** bump gitpython from 3.1.62 to 3.2.0 in /docs/sm/docs ([#574](https://github.com/clouddrove/smurf/issues/574))
* **deps:** bump urllib3 from 2.7.0 to 2.8.0 in /docs/sm/docs ([#571](https://github.com/clouddrove/smurf/issues/571))
* **deps:** bump pymdown-extensions in /docs/sm/docs ([#570](https://github.com/clouddrove/smurf/issues/570))
* **deps:** bump markdown from 3.10.3 to 3.11 in /docs/sm/docs ([#568](https://github.com/clouddrove/smurf/issues/568))
* **deps:** bump azure-pipelines-task-lib ([#573](https://github.com/clouddrove/smurf/issues/573))
* **deps:** bump helm.sh/helm/v3 from 3.21.4 to 3.22.0 ([#554](https://github.com/clouddrove/smurf/issues/554))
* **deps:** bump golang.org/x/term from 0.45.0 to 0.46.0 ([#553](https://github.com/clouddrove/smurf/issues/553))
* **deps:** bump github.com/sashabaranov/go-openai ([#556](https://github.com/clouddrove/smurf/issues/556))
* **deps:** bump gitpython from 3.1.61 to 3.1.62 in /docs/sm/docs ([#557](https://github.com/clouddrove/smurf/issues/557))
* **deps:** bump idna from 3.19 to 3.20 in /docs/sm/docs ([#561](https://github.com/clouddrove/smurf/issues/561))
* **deps:** bump platformdirs from 4.11.7 to 4.11.11 in /docs/sm/docs ([#563](https://github.com/clouddrove/smurf/issues/563))
* **deps:** bump mkdocs-git-revision-date-localized-plugin ([#564](https://github.com/clouddrove/smurf/issues/564))
* **deps:** bump pymdown-extensions in /docs/sm/docs ([#565](https://github.com/clouddrove/smurf/issues/565))
* **deps:** bump azure-pipelines-task-lib ([#562](https://github.com/clouddrove/smurf/issues/562))
* **deps:** bump docker/setup-qemu-action from 4.3.0 to 4.4.0 ([#559](https://github.com/clouddrove/smurf/issues/559))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml ([#555](https://github.com/clouddrove/smurf/issues/555))
* **deps:** bump golang.org/x/oauth2 from 0.36.0 to 0.37.0 ([#552](https://github.com/clouddrove/smurf/issues/552))

### Ci

* **docs:** queue Pages runs instead of racing them ([#566](https://github.com/clouddrove/smurf/issues/566))
* **security:** build covdata before the coverage run ([#579](https://github.com/clouddrove/smurf/issues/579))

### Docs

* **readme:** link clouddrove.com/open-source and fix the contact link ([#624](https://github.com/clouddrove/smurf/issues/624))

### Fix

* **ci:** clear the three issues failing the SonarCloud quality gate ([#580](https://github.com/clouddrove/smurf/issues/580))
* **release:** bump the Homebrew formula from the release workflow ([#551](https://github.com/clouddrove/smurf/issues/551))

### Pull Requests

* Merge pull request [#616](https://github.com/clouddrove/smurf/issues/616) from clouddrove/dependabot/pip/docs/sm/docs/mkdocs-material-9.8.0


<a name="v1.2.1"></a>
## [v1.2.1](https://github.com/clouddrove/smurf/compare/v1.2.0...v1.2.1) (2026-09-08)

### Fix

* **ci:** trigger post-release smoke on the Release run, not the release event ([#549](https://github.com/clouddrove/smurf/issues/549))
* **stf:** give fmt a --dir flag and accept the format alias ([#550](https://github.com/clouddrove/smurf/issues/550))


<a name="v1.2.0"></a>
## [v1.2.0](https://github.com/clouddrove/smurf/compare/v1.1.9...v1.2.0) (2026-09-07)

### Build

* **deps:** bump golang from 1.26-alpine to 1.27-alpine ([#528](https://github.com/clouddrove/smurf/issues/528))
* **deps:** bump platformdirs from 4.11.5 to 4.11.7 in /docs/sm/docs ([#521](https://github.com/clouddrove/smurf/issues/521))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml ([#520](https://github.com/clouddrove/smurf/issues/520))
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity ([#510](https://github.com/clouddrove/smurf/issues/510))
* **deps:** bump gitpython from 3.1.60 to 3.1.61 in /docs/sm/docs ([#516](https://github.com/clouddrove/smurf/issues/516))
* **deps:** bump platformdirs from 4.11.4 to 4.11.5 in /docs/sm/docs ([#515](https://github.com/clouddrove/smurf/issues/515))
* **deps:** bump docker/setup-qemu-action from 4.2.0 to 4.3.0 ([#518](https://github.com/clouddrove/smurf/issues/518))
* **deps:** bump actions/deploy-pages from 5.0.0 to 5.0.1 ([#517](https://github.com/clouddrove/smurf/issues/517))
* **deps:** bump softprops/action-gh-release from 3.0.2 to 3.0.3 ([#514](https://github.com/clouddrove/smurf/issues/514))
* **deps:** bump k8s.io/client-go from 0.36.4 to 0.37.0 ([#512](https://github.com/clouddrove/smurf/issues/512))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml ([#509](https://github.com/clouddrove/smurf/issues/509))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml ([#506](https://github.com/clouddrove/smurf/issues/506))
* **deps:** bump github.com/stretchr/testify from 1.12.0 to 1.12.1 ([#496](https://github.com/clouddrove/smurf/issues/496))
* **deps:** bump github.com/hashicorp/terraform-exec ([#498](https://github.com/clouddrove/smurf/issues/498))
* **deps:** bump k8s.io/client-go from 0.36.3 to 0.36.4 ([#500](https://github.com/clouddrove/smurf/issues/500))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml ([#499](https://github.com/clouddrove/smurf/issues/499))
* **deps:** bump github.com/stretchr/testify from 1.11.1 to 1.12.0 ([#493](https://github.com/clouddrove/smurf/issues/493))
* **deps:** bump helm.sh/helm/v3 from 3.21.3 to 3.21.4 ([#494](https://github.com/clouddrove/smurf/issues/494))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml ([#495](https://github.com/clouddrove/smurf/issues/495))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump actions/upload-artifact from 4 to 7
* **deps:** bump actions/checkout from 4 to 7
* **deps:** bump pymdown-extensions
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump github.com/sashabaranov/go-openai
* **deps:** bump oras.land/oras-go/v2
* **deps:** bump docker/login-action from 4.5.2 to 4.6.0
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump docker/login-action from 4.5.1 to 4.5.2
* **deps:** bump the pip group across 1 directory with 2 updates
* **deps:** bump docker/login-action from 4.5.0 to 4.5.1
* **deps:** bump k8s.io/client-go from 0.36.2 to 0.36.3
* **deps:** bump docker/login-action from 4.4.0 to 4.5.0
* **deps:** bump k8s.io/api from 0.36.2 to 0.36.3
* **deps:** bump pillow
* **deps:** bump actions/setup-python from 6 to 7
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump actions/setup-go from 6 to 7
* **deps:** bump golang.org/x/term from 0.44.0 to 0.45.0

### Chore

* remove unused azure extension svg icon
* **go:** align go.mod and CI on 1.27.1, harden the govulncheck gate ([#530](https://github.com/clouddrove/smurf/issues/530))
* **go:** move go.mod and CI to Go 1.26.8 ([#522](https://github.com/clouddrove/smurf/issues/522))

### Ci

* check that the skill still describes the code that exists ([#548](https://github.com/clouddrove/smurf/issues/548))
* smoke test the published release artifacts ([#535](https://github.com/clouddrove/smurf/issues/535))
* rehearse the release on pull requests and exercise all 59 subcommands ([#532](https://github.com/clouddrove/smurf/issues/532))
* run the integration suites and exercise the action on pull requests ([#531](https://github.com/clouddrove/smurf/issues/531))
* build the runtime image on pull requests ([#524](https://github.com/clouddrove/smurf/issues/524))
* validate docs builds on PRs, group k8s.io dependabot bumps ([#519](https://github.com/clouddrove/smurf/issues/519))
* harden pr-validation token scope and compile-check integration tests ([#503](https://github.com/clouddrove/smurf/issues/503))
* make azure extension publish manual only
* **security:** restore govulncheck and lint workflows, gate on reachable vulns ([#508](https://github.com/clouddrove/smurf/issues/508))
* **security:** build with Go 1.26.7 instead of 1.26.0 ([#507](https://github.com/clouddrove/smurf/issues/507))
* **security:** pin all actions to commit SHAs and scope workflow tokens ([#504](https://github.com/clouddrove/smurf/issues/504))

### Docs

* add azure devops marketplace usage
* add a smurf skill covering every subcommand and the test workflow ([#534](https://github.com/clouddrove/smurf/issues/534))
* **readme:** document the AI features and fix the opening for search ([#546](https://github.com/clouddrove/smurf/issues/546))
* **skill:** cover AI providers, caching and the Actions output layer ([#540](https://github.com/clouddrove/smurf/issues/540))
* **skill:** record the post-release smoke workflow ([#536](https://github.com/clouddrove/smurf/issues/536))
* **skill:** correct a stale warning and cover the last six changes ([#547](https://github.com/clouddrove/smurf/issues/547))
* **stf:** regenerate the CLI reference for stf plan ([#529](https://github.com/clouddrove/smurf/issues/529))

### Feat

* add azure devops extension publisher
* **ai:** fix the broken formatter, add cost controls, cache, and any OpenAI-compatible provider ([#537](https://github.com/clouddrove/smurf/issues/537))
* **ai:** broaden secret redaction before text reaches the AI provider ([#527](https://github.com/clouddrove/smurf/issues/527))
* **ci:** surface Helm failures in the GitHub Actions UI ([#538](https://github.com/clouddrove/smurf/issues/538))

### Fix

* resolve azure extension sonar findings
* **ai:** correct three defects in the central wiring ([#543](https://github.com/clouddrove/smurf/issues/543))
* **ai:** make --ai fire on every failure, from one place ([#541](https://github.com/clouddrove/smurf/issues/541))
* **ci:** report Helm failures that happen before the upgrade starts ([#539](https://github.com/clouddrove/smurf/issues/539))
* **cmd:** reject unknown subcommands instead of exiting 0 ([#533](https://github.com/clouddrove/smurf/issues/533))
* **deps:** track base images with dependabot, move off EOL alpine ([#525](https://github.com/clouddrove/smurf/issues/525))
* **deps:** cover pip and npm in dependabot, clear 14 of 18 alerts ([#505](https://github.com/clouddrove/smurf/issues/505))
* **docker:** honour Docker CLI contexts so sdkr works on Docker Desktop ([#542](https://github.com/clouddrove/smurf/issues/542))
* **helm:** fail an upgrade whose pods cannot start, and ground the AI in real state ([#545](https://github.com/clouddrove/smurf/issues/545))
* **security:** pin and verify every downloaded artifact ([#523](https://github.com/clouddrove/smurf/issues/523))
* **selm:** give install, rollback and upgrade their own timeout variables ([#526](https://github.com/clouddrove/smurf/issues/526))
* **stf:** exit non-zero when apply or destroy is declined

### Test

* **docker:** extract and cover the ECR push target logic ([#544](https://github.com/clouddrove/smurf/issues/544))

### Pull Requests

* Merge pull request [#511](https://github.com/clouddrove/smurf/issues/511) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-310fe7dd76ad70c730900ac46168fc7eb082ba73
* Merge pull request [#489](https://github.com/clouddrove/smurf/issues/489) from clouddrove/dependabot/github_actions/actions/checkout-7
* Merge pull request [#490](https://github.com/clouddrove/smurf/issues/490) from clouddrove/dependabot/github_actions/actions/upload-artifact-7
* Merge pull request [#492](https://github.com/clouddrove/smurf/issues/492) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-98bd1bc659ba3df111f725fc77488575f8dcf8ce
* Merge pull request [#485](https://github.com/clouddrove/smurf/issues/485) from clouddrove/dependabot/go_modules/github.com/sashabaranov/go-openai-1.42.0
* Merge pull request [#488](https://github.com/clouddrove/smurf/issues/488) from clouddrove/dependabot/pip/docs/sm/docs/pip-f8f175021c
* Merge pull request [#484](https://github.com/clouddrove/smurf/issues/484) from clouddrove/dependabot/go_modules/go_modules-457e7ab9fc
* Merge pull request [#487](https://github.com/clouddrove/smurf/issues/487) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-0c3e8bf6b3067e6284f0c7d3ceddb70a0042ff93
* Merge pull request [#483](https://github.com/clouddrove/smurf/issues/483) from clouddrove/dependabot/github_actions/docker/login-action-4.6.0
* Merge pull request [#482](https://github.com/clouddrove/smurf/issues/482) from clouddrove/feat/smurf-azure-extension
* Merge pull request [#466](https://github.com/clouddrove/smurf/issues/466) from clouddrove/dependabot/go_modules/golang.org/x/term-0.45.0
* Merge pull request [#480](https://github.com/clouddrove/smurf/issues/480) from clouddrove/dependabot/github_actions/docker/login-action-4.5.2
* Merge pull request [#481](https://github.com/clouddrove/smurf/issues/481) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-52af4dd15a24e48d757fe773416849d995396a3c
* Merge pull request [#473](https://github.com/clouddrove/smurf/issues/473) from somaz94/fix/stf-cancel-exit-code
* Merge pull request [#479](https://github.com/clouddrove/smurf/issues/479) from clouddrove/dependabot/pip/docs/sm/docs/pip-6ebe2ca733
* Merge pull request [#478](https://github.com/clouddrove/smurf/issues/478) from clouddrove/dependabot/github_actions/docker/login-action-4.5.1
* Merge pull request [#472](https://github.com/clouddrove/smurf/issues/472) from clouddrove/dependabot/pip/docs/sm/docs/pip-5bfe3a18f0
* Merge pull request [#474](https://github.com/clouddrove/smurf/issues/474) from clouddrove/dependabot/go_modules/k8s.io/client-go-0.36.3
* Merge pull request [#476](https://github.com/clouddrove/smurf/issues/476) from clouddrove/dependabot/go_modules/k8s.io/api-0.36.3
* Merge pull request [#477](https://github.com/clouddrove/smurf/issues/477) from clouddrove/dependabot/github_actions/docker/login-action-4.5.0
* Merge pull request [#468](https://github.com/clouddrove/smurf/issues/468) from clouddrove/dependabot/github_actions/actions/setup-go-7
* Merge pull request [#470](https://github.com/clouddrove/smurf/issues/470) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-ed07c00ef9232249b4d473588ff0573cbeaa9f07
* Merge pull request [#471](https://github.com/clouddrove/smurf/issues/471) from clouddrove/dependabot/github_actions/actions/setup-python-7


<a name="v1.1.9"></a>
## [v1.1.9](https://github.com/clouddrove/smurf/compare/v1.1.7...v1.1.9) (2026-07-18)

### Feat

* **stf:** add --detailed-exitcode support to smurf stf plan ([#469](https://github.com/clouddrove/smurf/issues/469))


<a name="v1.1.7"></a>
## [v1.1.7](https://github.com/clouddrove/smurf/compare/v1.1.7-beta...v1.1.7) (2026-07-17)


<a name="v1.1.7-beta"></a>
## [v1.1.7-beta](https://github.com/clouddrove/smurf/compare/v1.1.8...v1.1.7-beta) (2026-07-17)


<a name="v1.1.8"></a>
## [v1.1.8](https://github.com/clouddrove/smurf/compare/v1.1.6...v1.1.8) (2026-07-17)

### Fix

* smurf sdkr issue
* **stf-plan:** add detailed exitcode flag


<a name="v1.1.6"></a>
## [v1.1.6](https://github.com/clouddrove/smurf/compare/v1.1.6-beta...v1.1.6) (2026-07-14)

### Ci

* add golangci-lint gate (only-new-issues) ([#463](https://github.com/clouddrove/smurf/issues/463))
* add govulncheck vulnerability scan and coverage reporting ([#461](https://github.com/clouddrove/smurf/issues/461))

### Feat

* fix Azure ACR image push tagging and support comma-separated --build-arg values ([#460](https://github.com/clouddrove/smurf/issues/460))
* release automation, generated docs, completions, JSON output, and community files ([#459](https://github.com/clouddrove/smurf/issues/459))

### Fix

* correctness, safety, and security hardening across CLI, internal packages, build, and docs ([#458](https://github.com/clouddrove/smurf/issues/458))

### Test

* cover pure helpers in docker helm and terraform packages ([#464](https://github.com/clouddrove/smurf/issues/464))
* cover configs and internal/ai ([#462](https://github.com/clouddrove/smurf/issues/462))


<a name="v1.1.6-beta"></a>
## [v1.1.6-beta](https://github.com/clouddrove/smurf/compare/v1.1.5...v1.1.6-beta) (2026-07-13)

### Build

* **deps:** bump github.com/hashicorp/terraform-json
* **deps:** bump helm.sh/helm/v3 from 3.21.2 to 3.21.3 ([#440](https://github.com/clouddrove/smurf/issues/440))

### Feat

* add multi build argument support and fix push acr issue

### Pull Requests

* Merge pull request [#441](https://github.com/clouddrove/smurf/issues/441) from clouddrove/dependabot/go_modules/github.com/hashicorp/terraform-json-0.28.0


<a name="v1.1.5"></a>
## [v1.1.5](https://github.com/clouddrove/smurf/compare/v1.1.4...v1.1.5) (2026-07-03)

### Build

* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump helm.sh/helm/v3 from 3.21.1 to 3.21.2 ([#432](https://github.com/clouddrove/smurf/issues/432))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump actions/cache from 5 to 6
* **deps:** bump msgpack
* **deps:** bump github.com/containerd/containerd
* **deps:** bump actions/checkout from 6 to 7
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity
* **deps:** bump k8s.io/apimachinery from 0.36.1 to 0.36.2
* **deps:** bump the pip group across 1 directory with 2 updates
* **deps:** bump helm.sh/helm/v3 from 3.21.0 to 3.21.1 ([#426](https://github.com/clouddrove/smurf/issues/426))

### Fix

* add pod logs before pod down
* fix deployment validation for completed Kubernetes Job pods ([#430](https://github.com/clouddrove/smurf/issues/430))
* **selm:** update smurf selm log structure for failure pod

### Pull Requests

* Merge pull request [#438](https://github.com/clouddrove/smurf/issues/438) from clouddrove/fix/selm-logs
* Merge pull request [#437](https://github.com/clouddrove/smurf/issues/437) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-f6ef7e54f3a1f4e2a05a66ed1a8702c07ae94346
* Merge pull request [#436](https://github.com/clouddrove/smurf/issues/436) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-5a15692ae38a05cc3aa3b7ab6744add91e9b8591
* Merge pull request [#433](https://github.com/clouddrove/smurf/issues/433) from clouddrove/dependabot/go_modules/go_modules-6e0011ac6e
* Merge pull request [#434](https://github.com/clouddrove/smurf/issues/434) from clouddrove/dependabot/pip/docs/sm/docs/pip-b15cf8365f
* Merge pull request [#435](https://github.com/clouddrove/smurf/issues/435) from clouddrove/dependabot/github_actions/actions/cache-6
* Merge pull request [#431](https://github.com/clouddrove/smurf/issues/431) from clouddrove/dependabot/github_actions/actions/checkout-7
* Merge pull request [#428](https://github.com/clouddrove/smurf/issues/428) from clouddrove/dependabot/go_modules/k8s.io/apimachinery-0.36.2
* Merge pull request [#429](https://github.com/clouddrove/smurf/issues/429) from clouddrove/dependabot/go_modules/github.com/Azure/azure-sdk-for-go/sdk/azidentity-1.14.0
* Merge pull request [#427](https://github.com/clouddrove/smurf/issues/427) from clouddrove/dependabot/pip/docs/sm/docs/pip-cdb1555457


<a name="v1.1.4"></a>
## [v1.1.4](https://github.com/clouddrove/smurf/compare/v1.1.3...v1.1.4) (2026-05-27)

### Build

* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump k8s.io/apimachinery from 0.35.4 to 0.36.1 ([#412](https://github.com/clouddrove/smurf/issues/412))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/release-tag.yml ([#413](https://github.com/clouddrove/smurf/issues/413))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml ([#414](https://github.com/clouddrove/smurf/issues/414))
* **deps:** bump helm.sh/helm/v3 from 3.20.2 to 3.21.0 ([#415](https://github.com/clouddrove/smurf/issues/415))
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/release-tag.yml
* **deps:** bump urllib3
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/release-tag.yml
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml

### Fix

* Upgrade Go Version and Remove Auto Release Tag Creation from Workflows ([#419](https://github.com/clouddrove/smurf/issues/419))

### Pull Requests

* Merge pull request [#423](https://github.com/clouddrove/smurf/issues/423) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-ca8d61c90f059d7ed8c3fc608877d19cc5d965f5
* Merge pull request [#410](https://github.com/clouddrove/smurf/issues/410) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/release-tag.yml-4b2ff708285026c1211445c4acb213af1c6ff3ba
* Merge pull request [#411](https://github.com/clouddrove/smurf/issues/411) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-4b2ff708285026c1211445c4acb213af1c6ff3ba
* Merge pull request [#409](https://github.com/clouddrove/smurf/issues/409) from clouddrove/dependabot/pip/docs/sm/docs/pip-c30c77f42d
* Merge pull request [#407](https://github.com/clouddrove/smurf/issues/407) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-c165f939ce9ad3de94da8fc50b3368565bea4fda
* Merge pull request [#408](https://github.com/clouddrove/smurf/issues/408) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/release-tag.yml-c165f939ce9ad3de94da8fc50b3368565bea4fda


<a name="v1.1.3"></a>
## [v1.1.3](https://github.com/clouddrove/smurf/compare/v1.1.2...v1.1.3) (2026-05-05)

### Build

* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/release-tag.yml
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml

### Docs

* update CHANGELOG.md for v1.1.2

### Fix

* **provisionGHCR:** add warning for get environment variable ([#403](https://github.com/clouddrove/smurf/issues/403))

### Pull Requests

* Merge pull request [#405](https://github.com/clouddrove/smurf/issues/405) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-c0dc8f22e1836ac0a76ee7a7d9f4c2e30e5293e8
* Merge pull request [#406](https://github.com/clouddrove/smurf/issues/406) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/release-tag.yml-c0dc8f22e1836ac0a76ee7a7d9f4c2e30e5293e8


<a name="v1.1.2"></a>
## [v1.1.2](https://github.com/clouddrove/smurf/compare/v1.1.1...v1.1.2) (2026-04-30)

### Build

* **deps:** bump github.com/hashicorp/terraform-exec
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/release-tag.yml
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump go.opentelemetry.io/otel
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/release-tag.yml

### Fix

* replace ANSI escape sequences with pterm for safe, consistent show command output ([#397](https://github.com/clouddrove/smurf/issues/397))
* update go version 1.25.5 to 1.25.8 ([#396](https://github.com/clouddrove/smurf/issues/396))

### Pull Requests

* Merge pull request [#404](https://github.com/clouddrove/smurf/issues/404) from clouddrove/dependabot/go_modules/github.com/hashicorp/terraform-exec-0.25.2
* Merge pull request [#401](https://github.com/clouddrove/smurf/issues/401) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-0d9fa74b29d820d7ffe031704ec53bf7653c97c3
* Merge pull request [#402](https://github.com/clouddrove/smurf/issues/402) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/release-tag.yml-0d9fa74b29d820d7ffe031704ec53bf7653c97c3
* Merge pull request [#400](https://github.com/clouddrove/smurf/issues/400) from clouddrove/dependabot/go_modules/go_modules-c9a791322e
* Merge pull request [#392](https://github.com/clouddrove/smurf/issues/392) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/release-tag.yml-21cd5a8d11a5f01560103ac3fcae05835e9e3699
* Merge pull request [#393](https://github.com/clouddrove/smurf/issues/393) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-21cd5a8d11a5f01560103ac3fcae05835e9e3699


<a name="v1.1.1"></a>
## [v1.1.1](https://github.com/clouddrove/smurf/compare/v1.1.1-beta...v1.1.1) (2026-04-23)

### Fix

* replace ANSI escape sequences with pterm for safe, consistent show command output


<a name="v1.1.1-beta"></a>
## [v1.1.1-beta](https://github.com/clouddrove/smurf/compare/v1.1.0...v1.1.1-beta) (2026-04-23)

### Build

* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/pr-checks.yml
* **deps:** bump clouddrove/github-shared-workflows/.github/workflows/release-tag.yml

### Feat

* add smurf stf show command and fixed issue raised by clouddrove ci ([#388](https://github.com/clouddrove/smurf/issues/388))

### Pull Requests

* Merge pull request [#392](https://github.com/clouddrove/smurf/issues/392) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/release-tag.yml-21cd5a8d11a5f01560103ac3fcae05835e9e3699
* Merge pull request [#393](https://github.com/clouddrove/smurf/issues/393) from clouddrove/dependabot/github_actions/clouddrove/github-shared-workflows/dot-github/workflows/pr-checks.yml-21cd5a8d11a5f01560103ac3fcae05835e9e3699


<a name="v1.1.0"></a>
## [v1.1.0](https://github.com/clouddrove/smurf/compare/v1.0.11...v1.1.0) (2026-04-17)


<a name="v1.0.11"></a>
## [v1.0.11](https://github.com/clouddrove/smurf/compare/v1.0.10...v1.0.11) (2026-04-17)

### Build

* **deps:** bump k8s.io/client-go from 0.35.3 to 0.35.4

### Pull Requests

* Merge pull request [#367](https://github.com/clouddrove/smurf/issues/367) from clouddrove/dependabot/go_modules/k8s.io/client-go-0.35.4


<a name="v1.0.10"></a>
## [v1.0.10](https://github.com/clouddrove/smurf/compare/v1.0.9...v1.0.10) (2026-04-17)

### Build

* **deps:** bump k8s.io/api from 0.35.3 to 0.35.4

### Pull Requests

* Merge pull request [#368](https://github.com/clouddrove/smurf/issues/368) from clouddrove/dependabot/go_modules/k8s.io/api-0.35.4


<a name="v1.0.9"></a>
## [v1.0.9](https://github.com/clouddrove/smurf/compare/v1.0.8...v1.0.9) (2026-04-17)

### Build

* **deps:** bump k8s.io/apimachinery from 0.35.3 to 0.35.4

### Pull Requests

* Merge pull request [#369](https://github.com/clouddrove/smurf/issues/369) from clouddrove/dependabot/go_modules/k8s.io/apimachinery-0.35.4


<a name="v1.0.8"></a>
## [v1.0.8](https://github.com/clouddrove/smurf/compare/v1.0.7...v1.0.8) (2026-04-15)

### Build

* **deps:** bump actions/upload-pages-artifact from 4 to 5
* **deps:** bump pillow
* **deps:** bump softprops/action-gh-release from 2 to 3
* **deps:** bump helm.sh/helm/v3 from 3.20.1 to 3.20.2

### Feat

* enhance smurf stf init with complete Terraform flags and implement GitHub shared workflows ([#366](https://github.com/clouddrove/smurf/issues/366))

### Pull Requests

* Merge pull request [#365](https://github.com/clouddrove/smurf/issues/365) from clouddrove/dependabot/github_actions/actions/upload-pages-artifact-5
* Merge pull request [#364](https://github.com/clouddrove/smurf/issues/364) from clouddrove/dependabot/pip/docs/sm/docs/pip-489ca64b8d
* Merge pull request [#363](https://github.com/clouddrove/smurf/issues/363) from clouddrove/dependabot/github_actions/softprops/action-gh-release-3
* Merge pull request [#362](https://github.com/clouddrove/smurf/issues/362) from clouddrove/dependabot/go_modules/helm.sh/helm/v3-3.20.2


<a name="v1.0.7"></a>
## [v1.0.7](https://github.com/clouddrove/smurf/compare/v1.0.6...v1.0.7) (2026-04-08)

### Feat

* add github shared workflows and add smurf stf init flags


<a name="v1.0.6"></a>
## [v1.0.6](https://github.com/clouddrove/smurf/compare/v1.0.5...v1.0.6) (2026-04-06)

### Fix

* **plan:** Update terraform plan logs structure remove repeated lines
* **plan:** Update terraform plan logs structure


<a name="v1.0.5"></a>
## [v1.0.5](https://github.com/clouddrove/smurf/compare/v1.0.4...v1.0.5) (2026-04-06)

### Fix

* **plan:** Update terraform plan logs structure


<a name="v1.0.4"></a>
## [v1.0.4](https://github.com/clouddrove/smurf/compare/v1.0.3...v1.0.4) (2026-04-03)

### Fix

* Add support for applying Terraform plan file (tfplan) without manual approval in smurf stf ([#359](https://github.com/clouddrove/smurf/issues/359))


<a name="v1.0.3"></a>
## [v1.0.3](https://github.com/clouddrove/smurf/compare/v1.0.2...v1.0.3) (2026-04-02)

### Fix

* fix go vet
* resolve sonar qube issue


<a name="v1.0.2"></a>
## [v1.0.2](https://github.com/clouddrove/smurf/compare/v1.0.1...v1.0.2) (2026-04-01)

### Fix

* resolve smurf stf plan and  apply auto approve issue


<a name="v1.0.1"></a>
## [v1.0.1](https://github.com/clouddrove/smurf/compare/v1.0.1-beta...v1.0.1) (2026-04-01)


<a name="v1.0.1-beta"></a>
## [v1.0.1-beta](https://github.com/clouddrove/smurf/compare/v1.0.0...v1.0.1-beta) (2026-04-01)

### Build

* **deps:** bump requests
* **deps:** bump actions/deploy-pages from 4 to 5
* **deps:** bump k8s.io/client-go from 0.35.2 to 0.35.3
* **deps:** bump github.com/fatih/color from 1.18.0 to 1.19.0
* **deps:** bump k8s.io/api from 0.35.2 to 0.35.3
* **deps:** bump google.golang.org/grpc
* **deps:** bump helm.sh/helm/v3 from 3.20.0 to 3.20.1
* **deps:** bump golang.org/x/oauth2 from 0.35.0 to 0.36.0
* **deps:** bump docker/setup-qemu-action from 3 to 4
* **deps:** bump docker/login-action from 3 to 4
* **deps:** bump k8s.io/client-go from 0.35.1 to 0.35.2
* **deps:** bump k8s.io/api from 0.35.1 to 0.35.2
* **deps:** bump actions/upload-artifact from 6 to 7
* **deps:** bump actions/download-artifact from 7 to 8
* **deps:** bump github.com/pterm/pterm from 0.12.82 to 0.12.83
* **deps:** bump hashicorp/setup-terraform from 3 to 4

### Fix

* resolve smurf apply auto approve issue
* update CHANGELOG.md file

### Pull Requests

* Merge pull request [#357](https://github.com/clouddrove/smurf/issues/357) from clouddrove/dependabot/github_actions/actions/deploy-pages-5
* Merge pull request [#358](https://github.com/clouddrove/smurf/issues/358) from clouddrove/dependabot/pip/docs/sm/docs/pip-aa7cb66ac2
* Merge pull request [#354](https://github.com/clouddrove/smurf/issues/354) from clouddrove/dependabot/go_modules/k8s.io/client-go-0.35.3
* Merge pull request [#352](https://github.com/clouddrove/smurf/issues/352) from clouddrove/dependabot/go_modules/go_modules-9c5197dcb8
* Merge pull request [#355](https://github.com/clouddrove/smurf/issues/355) from clouddrove/dependabot/go_modules/k8s.io/api-0.35.3
* Merge pull request [#356](https://github.com/clouddrove/smurf/issues/356) from clouddrove/dependabot/go_modules/github.com/fatih/color-1.19.0
* Merge pull request [#340](https://github.com/clouddrove/smurf/issues/340) from clouddrove/fix/changelog
* Merge pull request [#351](https://github.com/clouddrove/smurf/issues/351) from clouddrove/dependabot/go_modules/helm.sh/helm/v3-3.20.1
* Merge pull request [#350](https://github.com/clouddrove/smurf/issues/350) from clouddrove/dependabot/go_modules/golang.org/x/oauth2-0.36.0
* Merge pull request [#348](https://github.com/clouddrove/smurf/issues/348) from clouddrove/dependabot/github_actions/docker/login-action-4
* Merge pull request [#349](https://github.com/clouddrove/smurf/issues/349) from clouddrove/dependabot/github_actions/docker/setup-qemu-action-4
* Merge pull request [#343](https://github.com/clouddrove/smurf/issues/343) from clouddrove/dependabot/github_actions/actions/download-artifact-8
* Merge pull request [#344](https://github.com/clouddrove/smurf/issues/344) from clouddrove/dependabot/github_actions/actions/upload-artifact-7
* Merge pull request [#345](https://github.com/clouddrove/smurf/issues/345) from clouddrove/dependabot/go_modules/k8s.io/client-go-0.35.2
* Merge pull request [#347](https://github.com/clouddrove/smurf/issues/347) from clouddrove/dependabot/go_modules/k8s.io/api-0.35.2
* Merge pull request [#342](https://github.com/clouddrove/smurf/issues/342) from clouddrove/dependabot/go_modules/github.com/pterm/pterm-0.12.83
* Merge pull request [#341](https://github.com/clouddrove/smurf/issues/341) from clouddrove/dependabot/github_actions/hashicorp/setup-terraform-4


<a name="v1.0.0"></a>
## [v1.0.0](https://github.com/clouddrove/smurf/compare/v0.1.7-Beta...v1.0.0) (2026-02-24)

### Build

* **deps:** bump github.com/hashicorp/terraform-exec
* **deps:** bump pillow ([#337](https://github.com/clouddrove/smurf/issues/337))
* **deps:** bump k8s.io/api from 0.35.0 to 0.35.1
* **deps:** bump k8s.io/client-go from 0.35.0 to 0.35.1
* **deps:** bump golang.org/x/oauth2 from 0.34.0 to 0.35.0

### Pull Requests

* Merge pull request [#338](https://github.com/clouddrove/smurf/issues/338) from clouddrove/dependabot/go_modules/github.com/hashicorp/terraform-exec-0.25.0
* Merge pull request [#335](https://github.com/clouddrove/smurf/issues/335) from clouddrove/dependabot/go_modules/k8s.io/client-go-0.35.1
* Merge pull request [#336](https://github.com/clouddrove/smurf/issues/336) from clouddrove/dependabot/go_modules/k8s.io/api-0.35.1
* Merge pull request [#333](https://github.com/clouddrove/smurf/issues/333) from clouddrove/dependabot/go_modules/golang.org/x/oauth2-0.35.0


<a name="v0.1.7-Beta"></a>
## [v0.1.7-Beta](https://github.com/clouddrove/smurf/compare/v0.1.6-Beta...v0.1.7-Beta) (2026-02-20)

### Fix

* Update deploy command


<a name="v0.1.6-Beta"></a>
## [v0.1.6-Beta](https://github.com/clouddrove/smurf/compare/v0.1.5-Beta...v0.1.6-Beta) (2026-02-18)

### Fix

* smurf selm command update
* scan and helm install command update


<a name="v0.1.5-Beta"></a>
## [v0.1.5-Beta](https://github.com/clouddrove/smurf/compare/v0.1.4-Beta...v0.1.5-Beta) (2026-02-18)

### Feat

* update plan commands
* add states command
* handle empty env variable

### Fix

* scan and helm install command update
* add parameter for release test
* remove unused parameter
* increase time out helm upgrade
* update kubernetes function for error handling


<a name="v0.1.4-Beta"></a>
## [v0.1.4-Beta](https://github.com/clouddrove/smurf/compare/v0.1.3...v0.1.4-Beta) (2026-01-27)

### Build

* **deps:** bump helm.sh/helm/v3 from 3.19.5 to 3.20.0

### Pull Requests

* Merge pull request [#331](https://github.com/clouddrove/smurf/issues/331) from clouddrove/dependabot/go_modules/helm.sh/helm/v3-3.20.0


<a name="v0.1.3"></a>
## [v0.1.3](https://github.com/clouddrove/smurf/compare/v0.1.3-Beta...v0.1.3) (2026-01-20)

### Pull Requests

* Merge pull request [#330](https://github.com/clouddrove/smurf/issues/330) from clouddrove/fix/smurf-stf


<a name="v0.1.3-Beta"></a>
## [v0.1.3-Beta](https://github.com/clouddrove/smurf/compare/v0.1.2-Beta...v0.1.3-Beta) (2026-01-20)


<a name="v0.1.2-Beta"></a>
## [v0.1.2-Beta](https://github.com/clouddrove/smurf/compare/v0.1.2...v0.1.2-Beta) (2026-01-20)


<a name="v0.1.2"></a>
## [v0.1.2](https://github.com/clouddrove/smurf/compare/v0.0.5-Beta...v0.1.2) (2026-01-20)

### Build

* **deps:** bump helm.sh/helm/v3 from 3.19.4 to 3.19.5
* **deps:** bump filelock
* **deps:** bump urllib3

### Pull Requests

* Merge pull request [#329](https://github.com/clouddrove/smurf/issues/329) from clouddrove/feat/OCI-chart
* Merge pull request [#326](https://github.com/clouddrove/smurf/issues/326) from clouddrove/feat/multi-threading
* Merge pull request [#328](https://github.com/clouddrove/smurf/issues/328) from clouddrove/dependabot/go_modules/helm.sh/helm/v3-3.19.5
* Merge pull request [#327](https://github.com/clouddrove/smurf/issues/327) from clouddrove/dependabot/pip/docs/sm/docs/pip-81c3d069c8
* Merge pull request [#325](https://github.com/clouddrove/smurf/issues/325) from clouddrove/dependabot/pip/docs/sm/docs/pip-8177a8837a


<a name="v0.0.5-Beta"></a>
## [v0.0.5-Beta](https://github.com/clouddrove/smurf/compare/v0.0.4-Beta...v0.0.5-Beta) (2026-01-20)


<a name="v0.0.4-Beta"></a>
## [v0.0.4-Beta](https://github.com/clouddrove/smurf/compare/v0.0.3-Beta...v0.0.4-Beta) (2026-01-20)


<a name="v0.0.3-Beta"></a>
## [v0.0.3-Beta](https://github.com/clouddrove/smurf/compare/v0.0.2-Beta...v0.0.3-Beta) (2026-01-20)


<a name="v0.0.2-Beta"></a>
## [v0.0.2-Beta](https://github.com/clouddrove/smurf/compare/v0.0.2-beta...v0.0.2-Beta) (2026-01-20)


<a name="v0.0.2-beta"></a>
## [v0.0.2-beta](https://github.com/clouddrove/smurf/compare/v0.0.4-beta...v0.0.2-beta) (2026-01-20)


<a name="v0.0.4-beta"></a>
## [v0.0.4-beta](https://github.com/clouddrove/smurf/compare/v0.0.3-beta...v0.0.4-beta) (2026-01-20)


<a name="v0.0.3-beta"></a>
## [v0.0.3-beta](https://github.com/clouddrove/smurf/compare/v0.1.1-beta...v0.0.3-beta) (2026-01-20)


<a name="v0.1.1-beta"></a>
## [v0.1.1-beta](https://github.com/clouddrove/smurf/compare/v0.1.0...v0.1.1-beta) (2026-01-20)

### Build

* **deps:** bump douglascamata/setup-docker-macos-action
* **deps:** bump k8s.io/client-go from 0.34.3 to 0.35.0 ([#319](https://github.com/clouddrove/smurf/issues/319))
* **deps:** bump filelock
* **deps:** bump pymdown-extensions

### Pull Requests

* Merge pull request [#322](https://github.com/clouddrove/smurf/issues/322) from clouddrove/dependabot/github_actions/douglascamata/setup-docker-macos-action-1.1.0
* Merge pull request [#318](https://github.com/clouddrove/smurf/issues/318) from clouddrove/dependabot/pip/docs/sm/docs/pip-c4ff2e68b4
* Merge pull request [#317](https://github.com/clouddrove/smurf/issues/317) from clouddrove/dependabot/pip/docs/sm/docs/pip-d9bbda99d0


<a name="v0.1.0"></a>
## [v0.1.0](https://github.com/clouddrove/smurf/compare/v0.2.5-beta...v0.1.0) (2025-12-15)

### Build

* **deps:** bump helm.sh/helm/v3 from 3.19.3 to 3.19.4
* **deps:** bump actions/upload-artifact from 5 to 6
* **deps:** bump actions/download-artifact from 6 to 7
* **deps:** bump actions/cache from 4 to 5
* **deps:** bump helm.sh/helm/v3 from 3.19.2 to 3.19.3
* **deps:** bump k8s.io/api from 0.34.2 to 0.34.3
* **deps:** bump k8s.io/apimachinery from 0.34.2 to 0.34.3
* **deps:** bump k8s.io/client-go from 0.34.2 to 0.34.3
* **deps:** bump golang.org/x/oauth2 from 0.33.0 to 0.34.0
* **deps:** bump urllib3
* **deps:** bump github.com/spf13/cobra from 1.10.1 to 1.10.2

### Pull Requests

* Merge pull request [#315](https://github.com/clouddrove/smurf/issues/315) from clouddrove/dependabot/github_actions/actions/upload-artifact-6
* Merge pull request [#314](https://github.com/clouddrove/smurf/issues/314) from clouddrove/dependabot/github_actions/actions/download-artifact-7
* Merge pull request [#316](https://github.com/clouddrove/smurf/issues/316) from clouddrove/dependabot/go_modules/helm.sh/helm/v3-3.19.4
* Merge pull request [#312](https://github.com/clouddrove/smurf/issues/312) from clouddrove/dependabot/github_actions/actions/cache-5
* Merge pull request [#310](https://github.com/clouddrove/smurf/issues/310) from clouddrove/dependabot/go_modules/helm.sh/helm/v3-3.19.3
* Merge pull request [#306](https://github.com/clouddrove/smurf/issues/306) from clouddrove/dependabot/go_modules/k8s.io/api-0.34.3
* Merge pull request [#307](https://github.com/clouddrove/smurf/issues/307) from clouddrove/dependabot/go_modules/k8s.io/client-go-0.34.3
* Merge pull request [#308](https://github.com/clouddrove/smurf/issues/308) from clouddrove/dependabot/go_modules/k8s.io/apimachinery-0.34.3
* Merge pull request [#305](https://github.com/clouddrove/smurf/issues/305) from clouddrove/dependabot/go_modules/golang.org/x/oauth2-0.34.0
* Merge pull request [#304](https://github.com/clouddrove/smurf/issues/304) from clouddrove/dependabot/pip/docs/sm/docs/pip-a6aa50acab
* Merge pull request [#302](https://github.com/clouddrove/smurf/issues/302) from clouddrove/dependabot/go_modules/github.com/spf13/cobra-1.10.2


<a name="v0.2.5-beta"></a>
## [v0.2.5-beta](https://github.com/clouddrove/smurf/compare/v0.2.4-beta...v0.2.5-beta) (2025-12-12)


<a name="v0.2.4-beta"></a>
## [v0.2.4-beta](https://github.com/clouddrove/smurf/compare/v0.2.3-beta...v0.2.4-beta) (2025-12-11)

### Fix

* update smurf terraform provision command
* smurf stf plan --out flag update


<a name="v0.2.3-beta"></a>
## [v0.2.3-beta](https://github.com/clouddrove/smurf/compare/v0.2.2-beta...v0.2.3-beta) (2025-12-11)

### Fix

* smurf stf apply logs

### Reverts

* added context in ai


<a name="v0.2.2-beta"></a>
## [v0.2.2-beta](https://github.com/clouddrove/smurf/compare/v0.0.9...v0.2.2-beta) (2025-12-03)

### Fix

* smurf terraform plan support -out


<a name="v0.0.9"></a>
## [v0.0.9](https://github.com/clouddrove/smurf/compare/v0.2.1-beta...v0.0.9) (2025-11-26)


<a name="v0.2.1-beta"></a>
## [v0.2.1-beta](https://github.com/clouddrove/smurf/compare/v0.2.0-beat...v0.2.1-beta) (2025-11-24)

### Build

* **deps:** bump actions/checkout from 5 to 6
* **deps:** bump golang.org/x/crypto

### Feat

* add smurf sdkr for google cloud platform(GCP)

### Pull Requests

* Merge pull request [#299](https://github.com/clouddrove/smurf/issues/299) from clouddrove/dependabot/github_actions/actions/checkout-6
* Merge pull request [#298](https://github.com/clouddrove/smurf/issues/298) from clouddrove/dependabot/go_modules/go_modules-dd7da38a6b


<a name="v0.2.0-beat"></a>
## [v0.2.0-beat](https://github.com/clouddrove/smurf/compare/v0.0.8...v0.2.0-beat) (2025-11-19)

### Build

* **deps:** bump helm.sh/helm/v3 from 3.19.1 to 3.19.2
* **deps:** bump k8s.io/api from 0.34.1 to 0.34.2
* **deps:** bump k8s.io/apimachinery from 0.34.1 to 0.34.2
* **deps:** bump k8s.io/client-go from 0.34.1 to 0.34.2

### Feat

* add history max flag for smurf selm

### Pull Requests

* Merge pull request [#293](https://github.com/clouddrove/smurf/issues/293) from clouddrove/dependabot/go_modules/helm.sh/helm/v3-3.19.2
* Merge pull request [#294](https://github.com/clouddrove/smurf/issues/294) from clouddrove/dependabot/go_modules/k8s.io/client-go-0.34.2
* Merge pull request [#295](https://github.com/clouddrove/smurf/issues/295) from clouddrove/dependabot/go_modules/k8s.io/apimachinery-0.34.2
* Merge pull request [#296](https://github.com/clouddrove/smurf/issues/296) from clouddrove/dependabot/go_modules/k8s.io/api-0.34.2


<a name="v0.0.8"></a>
## [v0.0.8](https://github.com/clouddrove/smurf/compare/v0.1.9-beta...v0.0.8) (2025-11-11)

### Build

* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity
* **deps:** bump helm.sh/helm/v3 from 3.19.0 to 3.19.1
* **deps:** bump douglascamata/setup-docker-macos-action
* **deps:** bump golang.org/x/oauth2 from 0.32.0 to 0.33.0
* **deps:** bump github.com/containerd/containerd
* **deps:** bump github.com/docker/docker

### Pull Requests

* Merge pull request [#290](https://github.com/clouddrove/smurf/issues/290) from clouddrove/dependabot/github_actions/douglascamata/setup-docker-macos-action-1.0.2
* Merge pull request [#291](https://github.com/clouddrove/smurf/issues/291) from clouddrove/dependabot/go_modules/helm.sh/helm/v3-3.19.1
* Merge pull request [#292](https://github.com/clouddrove/smurf/issues/292) from clouddrove/dependabot/go_modules/github.com/Azure/azure-sdk-for-go/sdk/azidentity-1.13.1
* Merge pull request [#288](https://github.com/clouddrove/smurf/issues/288) from clouddrove/dependabot/go_modules/golang.org/x/oauth2-0.33.0
* Merge pull request [#285](https://github.com/clouddrove/smurf/issues/285) from clouddrove/dependabot/go_modules/github.com/docker/docker-28.5.2incompatible
* Merge pull request [#286](https://github.com/clouddrove/smurf/issues/286) from clouddrove/dependabot/go_modules/go_modules-6b61ce4306


<a name="v0.1.9-beta"></a>
## [v0.1.9-beta](https://github.com/clouddrove/smurf/compare/v0.1.8-beta...v0.1.9-beta) (2025-11-10)

### Feat

* change logs and update format command
* Add smurf terraform


<a name="v0.1.8-beta"></a>
## [v0.1.8-beta](https://github.com/clouddrove/smurf/compare/v0.0.7...v0.1.8-beta) (2025-11-07)

### Feat

* Add smurf terraform
* update docs with latest changes


<a name="v0.0.7"></a>
## [v0.0.7](https://github.com/clouddrove/smurf/compare/v0.1.7-beta...v0.0.7) (2025-11-04)

### Build

* **deps:** bump actions/download-artifact from 5 to 6
* **deps:** bump actions/upload-artifact from 4 to 5

### Pull Requests

* Merge pull request [#280](https://github.com/clouddrove/smurf/issues/280) from clouddrove/dependabot/github_actions/actions/upload-artifact-5
* Merge pull request [#281](https://github.com/clouddrove/smurf/issues/281) from clouddrove/dependabot/github_actions/actions/download-artifact-6


<a name="v0.1.7-beta"></a>
## [v0.1.7-beta](https://github.com/clouddrove/smurf/compare/v0.1.6-beta...v0.1.7-beta) (2025-11-04)

### Feat

* improve code suggested by Gemini AI


<a name="v0.1.6-beta"></a>
## [v0.1.6-beta](https://github.com/clouddrove/smurf/compare/v0.1.5-beta...v0.1.6-beta) (2025-11-03)

### Feat

* improve code suggested by Gemini AI
* improve code suggested by Gemini AI
* improve code suggested by Gemini AI
* improve code suggested by Gemini AI
* improve code suggested by Gemini AI


<a name="v0.1.5-beta"></a>
## [v0.1.5-beta](https://github.com/clouddrove/smurf/compare/v0.1.4-beta...v0.1.5-beta) (2025-10-31)

### Feat

* Update the code as suggested by Gemini AI.


<a name="v0.1.4-beta"></a>
## [v0.1.4-beta](https://github.com/clouddrove/smurf/compare/v0.1.3-beta...v0.1.4-beta) (2025-10-31)

### Feat

* update smurf provision GHCR logs


<a name="v0.1.3-beta"></a>
## [v0.1.3-beta](https://github.com/clouddrove/smurf/compare/v0.1.2-beta...v0.1.3-beta) (2025-10-31)

### Feat

* Add GHCR repo feature


<a name="v0.1.2-beta"></a>
## [v0.1.2-beta](https://github.com/clouddrove/smurf/compare/v0.1.1...v0.1.2-beta) (2025-10-31)

### Feat

* Add GHCR repo feature


<a name="v0.1.1"></a>
## [v0.1.1](https://github.com/clouddrove/smurf/compare/v0.1.0-beta...v0.1.1) (2025-10-30)

### Feat

* add smurf deploy command


<a name="v0.1.0-beta"></a>
## [v0.1.0-beta](https://github.com/clouddrove/smurf/compare/v0.0.6...v0.1.0-beta) (2025-10-27)

### Build

* **deps:** bump github.com/pterm/pterm from 0.12.81 to 0.12.82 ([#279](https://github.com/clouddrove/smurf/issues/279))
* **deps:** bump golang.org/x/oauth2 from 0.31.0 to 0.32.0 ([#277](https://github.com/clouddrove/smurf/issues/277))
* **deps:** bump github.com/docker/docker ([#276](https://github.com/clouddrove/smurf/issues/276))
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity ([#275](https://github.com/clouddrove/smurf/issues/275))
* **deps:** bump douglascamata/setup-docker-macos-action ([#274](https://github.com/clouddrove/smurf/issues/274))

### Feat

* add smurf selm init command
* add command for push docker image on ghcr


<a name="v0.0.6"></a>
## [v0.0.6](https://github.com/clouddrove/smurf/compare/v0.0.06...v0.0.6) (2025-10-03)


<a name="v0.0.06"></a>
## [v0.0.06](https://github.com/clouddrove/smurf/compare/v0.0.8-Beta...v0.0.06) (2025-10-03)

### Build

* **deps:** bump github.com/docker/docker

### Feat

* Updated smurf selm with code changes suggested by Gemini AI
* Updated smurf selm with code changes suggested by Gemini AI
* Updated smurf selm with code changes suggested by Gemini AI
* Updated smurf selm with code changes suggested by Gemini AI
* Updated smurf selm with code changes suggested by Gemini AI
* Updated smurf selm with code changes suggested by Gemini AI
* Updated smurf selm with code changes suggested by Gemini AI
* Updated smurf selm with code changes suggested by Gemini AI
* Updated smurf selm with code changes suggested by Gemini AI
* Updated smurf selm with code changes suggested by Gemini AI
* update error log structure for selm

### Pull Requests

* Merge pull request [#273](https://github.com/clouddrove/smurf/issues/273) from clouddrove/feat/selm-logs
* Merge pull request [#271](https://github.com/clouddrove/smurf/issues/271) from clouddrove/dependabot/go_modules/github.com/docker/docker-28.5.0incompatible


<a name="v0.0.8-Beta"></a>
## [v0.0.8-Beta](https://github.com/clouddrove/smurf/compare/v0.0.7-Beta...v0.0.8-Beta) (2025-10-01)

### Feat

* update error log structure for selm


<a name="v0.0.7-Beta"></a>
## [v0.0.7-Beta](https://github.com/clouddrove/smurf/compare/v0.0.6-Beta...v0.0.7-Beta) (2025-09-30)

### Feat

* update smurf selm log structure


<a name="v0.0.6-Beta"></a>
## [v0.0.6-Beta](https://github.com/clouddrove/smurf/compare/v0.0.5...v0.0.6-Beta) (2025-09-29)


<a name="v0.0.5"></a>
## [v0.0.5](https://github.com/clouddrove/smurf/compare/v0.0.9-beta...v0.0.5) (2025-09-23)


<a name="v0.0.9-beta"></a>
## [v0.0.9-beta](https://github.com/clouddrove/smurf/compare/v0.0.8-beta...v0.0.9-beta) (2025-09-23)

### Fix

* selm template command issue
* selm template command issue

### Pull Requests

* Merge pull request [#268](https://github.com/clouddrove/smurf/issues/268) from clouddrove/fix/time-issue


<a name="v0.0.8-beta"></a>
## [v0.0.8-beta](https://github.com/clouddrove/smurf/compare/v0.0.7-beta...v0.0.8-beta) (2025-09-22)

### Build

* **deps:** bump github.com/hashicorp/terraform-exec
* **deps:** bump github.com/hashicorp/terraform-json
* **deps:** bump github.com/hashicorp/terraform-json
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity
* **deps:** bump helm.sh/helm/v3 from 3.18.6 to 3.19.0 ([#260](https://github.com/clouddrove/smurf/issues/260))
* **deps:** bump k8s.io/client-go from 0.34.0 to 0.34.1 ([#257](https://github.com/clouddrove/smurf/issues/257))

### Fix

* resolve readiness issue
* resolve readiness issue

### Pull Requests

* Merge pull request [#264](https://github.com/clouddrove/smurf/issues/264) from clouddrove/dependabot/go_modules/github.com/hashicorp/terraform-exec-0.24.0
* Merge pull request [#265](https://github.com/clouddrove/smurf/issues/265) from clouddrove/dependabot/go_modules/github.com/hashicorp/terraform-json-0.27.2
* Merge pull request [#262](https://github.com/clouddrove/smurf/issues/262) from clouddrove/dependabot/go_modules/github.com/Azure/azure-sdk-for-go/sdk/azidentity-1.12.0
* Merge pull request [#263](https://github.com/clouddrove/smurf/issues/263) from clouddrove/dependabot/go_modules/github.com/hashicorp/terraform-json-0.27.1


<a name="v0.0.7-beta"></a>
## [v0.0.7-beta](https://github.com/clouddrove/smurf/compare/beta-v0.0.5...v0.0.7-beta) (2025-09-15)


<a name="beta-v0.0.5"></a>
## [beta-v0.0.5](https://github.com/clouddrove/smurf/compare/v0.0.6-beta...beta-v0.0.5) (2025-09-15)

### Feat

* test new log structure
* test new log structure


<a name="v0.0.6-beta"></a>
## [v0.0.6-beta](https://github.com/clouddrove/smurf/compare/v0.0.5-beta...v0.0.6-beta) (2025-09-15)

### Feat

* test new log structure


<a name="v0.0.5-beta"></a>
## [v0.0.5-beta](https://github.com/clouddrove/smurf/compare/v0.0.4...v0.0.5-beta) (2025-09-08)

### Build

* **deps:** bump golang.org/x/oauth2 from 0.30.0 to 0.31.0 ([#256](https://github.com/clouddrove/smurf/issues/256))
* **deps:** bump github.com/docker/docker
* **deps:** bump actions/setup-go from 5 to 6
* **deps:** bump actions/setup-python from 5 to 6
* **deps:** bump github.com/spf13/cobra from 1.9.1 to 1.10.1 ([#251](https://github.com/clouddrove/smurf/issues/251))

### Feat

* update selm install log structure

### Pull Requests

* Merge pull request [#252](https://github.com/clouddrove/smurf/issues/252) from clouddrove/dependabot/github_actions/actions/setup-python-6
* Merge pull request [#253](https://github.com/clouddrove/smurf/issues/253) from clouddrove/dependabot/github_actions/actions/setup-go-6
* Merge pull request [#254](https://github.com/clouddrove/smurf/issues/254) from clouddrove/dependabot/go_modules/github.com/docker/docker-28.4.0incompatible


<a name="v0.0.4"></a>
## [v0.0.4](https://github.com/clouddrove/smurf/compare/v0.0.3...v0.0.4) (2025-09-01)

### Build

* **deps:** bump k8s.io/client-go from 0.33.3 to 0.34.0 ([#247](https://github.com/clouddrove/smurf/issues/247))
* **deps:** bump github.com/hashicorp/terraform-exec ([#246](https://github.com/clouddrove/smurf/issues/246))
* **deps:** bump k8s.io/apimachinery from 0.33.4 to 0.34.0 ([#245](https://github.com/clouddrove/smurf/issues/245))
* **deps:** bump github.com/stretchr/testify from 1.11.0 to 1.11.1 ([#244](https://github.com/clouddrove/smurf/issues/244))

### Feat

* Add support for `--wait` flag in `smurf selm upgrade` command ([#243](https://github.com/clouddrove/smurf/issues/243))

### Feat

* update claude pr workflows for testing ([#242](https://github.com/clouddrove/smurf/issues/242))

### Pull Requests

* Merge pull request [#248](https://github.com/clouddrove/smurf/issues/248) from clouddrove/fix/cloud-workflow


<a name="v0.0.3"></a>
## [v0.0.3](https://github.com/clouddrove/smurf/compare/v0.0.2...v0.0.3) (2025-08-26)

### Build

* **deps:** bump actions/upload-pages-artifact from 3 to 4 ([#240](https://github.com/clouddrove/smurf/issues/240))
* **deps:** bump github.com/stretchr/testify from 1.10.0 to 1.11.0 ([#239](https://github.com/clouddrove/smurf/issues/239))

### Fix

* Add repo chart support in upgrade ([#241](https://github.com/clouddrove/smurf/issues/241))


<a name="v0.0.2"></a>
## [v0.0.2](https://github.com/clouddrove/smurf/compare/v0.0.1...v0.0.2) (2025-08-21)

### Build

* **deps:** bump helm.sh/helm/v3 from 3.18.5 to 3.18.6 ([#237](https://github.com/clouddrove/smurf/issues/237))
* **deps:** bump github.com/aws/aws-sdk-go from 1.55.7 to 1.55.8 ([#236](https://github.com/clouddrove/smurf/issues/236))
* **deps:** bump k8s.io/api from 0.33.3 to 0.33.4 ([#235](https://github.com/clouddrove/smurf/issues/235))
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity ([#234](https://github.com/clouddrove/smurf/issues/234))
* **deps:** bump github.com/hashicorp/terraform-json ([#233](https://github.com/clouddrove/smurf/issues/233))


<a name="v0.0.1"></a>
## v0.0.1 (2025-08-20)

### Build

* **deps:** bump the go_modules group with 2 updates ([#230](https://github.com/clouddrove/smurf/issues/230))
* **deps:** bump helm.sh/helm/v3 from 3.18.5 to 3.18.6 ([#227](https://github.com/clouddrove/smurf/issues/227))
* **deps:** bump helm.sh/helm/v3 in the go_modules group ([#226](https://github.com/clouddrove/smurf/issues/226))
* **deps:** bump k8s.io/api from 0.33.3 to 0.33.4 ([#221](https://github.com/clouddrove/smurf/issues/221))
* **deps:** bump github.com/hashicorp/terraform-json ([#220](https://github.com/clouddrove/smurf/issues/220))
* **deps:** bump actions/checkout from 4 to 5 ([#217](https://github.com/clouddrove/smurf/issues/217))
* **deps:** bump actions/download-artifact from 4 to 5 ([#216](https://github.com/clouddrove/smurf/issues/216))
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity ([#215](https://github.com/clouddrove/smurf/issues/215))
* **deps:** bump github.com/aws/aws-sdk-go from 1.55.7 to 1.55.8 ([#214](https://github.com/clouddrove/smurf/issues/214))
* **deps:** bump github.com/docker/docker in the go_modules group ([#213](https://github.com/clouddrove/smurf/issues/213))
* **deps:** bump k8s.io/client-go from 0.33.2 to 0.33.3 ([#206](https://github.com/clouddrove/smurf/issues/206))
* **deps:** bump github.com/docker/docker ([#201](https://github.com/clouddrove/smurf/issues/201))
* **deps:** bump helm.sh/helm/v3 in the go_modules group ([#197](https://github.com/clouddrove/smurf/issues/197))
* **deps:** bump github.com/docker/docker ([#194](https://github.com/clouddrove/smurf/issues/194))
* **deps:** bump github.com/docker/docker ([#193](https://github.com/clouddrove/smurf/issues/193))
* **deps:** bump k8s.io/api from 0.33.1 to 0.33.2 ([#190](https://github.com/clouddrove/smurf/issues/190))
* **deps:** bump urllib3 ([#189](https://github.com/clouddrove/smurf/issues/189))
* **deps:** bump helm.sh/helm/v3 from 3.18.2 to 3.18.3 ([#188](https://github.com/clouddrove/smurf/issues/188))
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity ([#186](https://github.com/clouddrove/smurf/issues/186))
* **deps:** bump requests ([#185](https://github.com/clouddrove/smurf/issues/185))
* **deps:** bump github.com/pterm/pterm from 0.12.80 to 0.12.81 ([#182](https://github.com/clouddrove/smurf/issues/182))
* **deps:** bump helm.sh/helm/v3 from 3.18.1 to 3.18.2 ([#180](https://github.com/clouddrove/smurf/issues/180))
* **deps:** bump github.com/docker/docker ([#179](https://github.com/clouddrove/smurf/issues/179))
* **deps:** bump github.com/docker/docker ([#177](https://github.com/clouddrove/smurf/issues/177))
* **deps:** bump helm.sh/helm/v3 from 3.18.0 to 3.18.1 ([#176](https://github.com/clouddrove/smurf/issues/176))
* **deps:** bump k8s.io/api from 0.32.2 to 0.33.1 ([#169](https://github.com/clouddrove/smurf/issues/169))
* **deps:** bump github.com/hashicorp/terraform-json ([#158](https://github.com/clouddrove/smurf/issues/158))
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity ([#157](https://github.com/clouddrove/smurf/issues/157))
* **deps:** bump golang.org/x/oauth2 from 0.29.0 to 0.30.0 ([#156](https://github.com/clouddrove/smurf/issues/156))
* **deps:** bump github.com/aws/aws-sdk-go from 1.55.6 to 1.55.7 ([#149](https://github.com/clouddrove/smurf/issues/149))
* **deps:** bump github.com/docker/docker ([#148](https://github.com/clouddrove/smurf/issues/148))
* **deps:** bump github.com/docker/docker ([#147](https://github.com/clouddrove/smurf/issues/147))
* **deps:** bump douglascamata/setup-docker-macos-action ([#146](https://github.com/clouddrove/smurf/issues/146))
* **deps:** bump github.com/hashicorp/terraform-exec ([#144](https://github.com/clouddrove/smurf/issues/144))
* **deps:** bump helm.sh/helm/v3 from 3.17.2 to 3.17.3 ([#143](https://github.com/clouddrove/smurf/issues/143))
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity ([#142](https://github.com/clouddrove/smurf/issues/142))
* **deps:** bump golang.org/x/oauth2 from 0.28.0 to 0.29.0 ([#139](https://github.com/clouddrove/smurf/issues/139))
* **deps:** bump github.com/docker/docker ([#132](https://github.com/clouddrove/smurf/issues/132))
* **deps:** bump github.com/golang-jwt/jwt/v5 in the go_modules group ([#130](https://github.com/clouddrove/smurf/issues/130))
* **deps:** bump github.com/docker/docker ([#125](https://github.com/clouddrove/smurf/issues/125))
* **deps:** bump github.com/containerd/containerd ([#123](https://github.com/clouddrove/smurf/issues/123))
* **deps:** bump helm.sh/helm/v3 from 3.17.1 to 3.17.2 ([#119](https://github.com/clouddrove/smurf/issues/119))
* **deps:** bump golang.org/x/net in the go_modules group ([#117](https://github.com/clouddrove/smurf/issues/117))
* **deps:** bump k8s.io/apimachinery from 0.32.2 to 0.32.3 ([#115](https://github.com/clouddrove/smurf/issues/115))
* **deps:** bump golang.org/x/oauth2 from 0.27.0 to 0.28.0 ([#111](https://github.com/clouddrove/smurf/issues/111))
* **deps:** bump github.com/docker/docker ([#108](https://github.com/clouddrove/smurf/issues/108))
* **deps:** bump golang.org/x/oauth2 from 0.26.0 to 0.27.0 ([#107](https://github.com/clouddrove/smurf/issues/107))
* **deps:** bump github.com/docker/docker ([#104](https://github.com/clouddrove/smurf/issues/104))
* **deps:** bump github.com/spf13/cobra from 1.8.1 to 1.9.1 ([#97](https://github.com/clouddrove/smurf/issues/97))
* **deps:** bump k8s.io/apimachinery from 0.32.1 to 0.32.2 ([#94](https://github.com/clouddrove/smurf/issues/94))
* **deps:** bump helm.sh/helm/v3 from 3.16.4 to 3.17.1 ([#91](https://github.com/clouddrove/smurf/issues/91))
* **deps:** bump github.com/hashicorp/terraform-exec ([#89](https://github.com/clouddrove/smurf/issues/89))
* **deps:** bump golang.org/x/oauth2 from 0.25.0 to 0.26.0 ([#83](https://github.com/clouddrove/smurf/issues/83))
* **deps:** bump github.com/docker/docker ([#77](https://github.com/clouddrove/smurf/issues/77))
* **deps:** bump github.com/hashicorp/terraform-exec ([#78](https://github.com/clouddrove/smurf/issues/78))
* **deps:** bump github.com/Azure/azure-sdk-for-go/sdk/azidentity ([#69](https://github.com/clouddrove/smurf/issues/69))
* **deps:** bump k8s.io/apimachinery from 0.31.4 to 0.32.1 ([#66](https://github.com/clouddrove/smurf/issues/66))
* **deps:** bump github.com/aws/aws-sdk-go from 1.55.5 to 1.55.6 ([#65](https://github.com/clouddrove/smurf/issues/65))
* **deps:** bump github.com/docker/docker ([#63](https://github.com/clouddrove/smurf/issues/63))
* **deps:** bump golang.org/x/oauth2 from 0.24.0 to 0.25.0 ([#59](https://github.com/clouddrove/smurf/issues/59))
* **deps:** bump github.com/moby/term from 0.5.0 to 0.5.2 ([#58](https://github.com/clouddrove/smurf/issues/58))
* **deps:** bump jinja2 ([#57](https://github.com/clouddrove/smurf/issues/57))
* **deps:** bump github.com/docker/docker ([#56](https://github.com/clouddrove/smurf/issues/56))
* **deps:** bump helm.sh/helm/v3 from 3.16.3 to 3.16.4 ([#54](https://github.com/clouddrove/smurf/issues/54))
* **deps:** bump golang.org/x/crypto in the go_modules group ([#52](https://github.com/clouddrove/smurf/issues/52))
* **deps:** bump k8s.io/api from 0.31.2 to 0.31.4 ([#48](https://github.com/clouddrove/smurf/issues/48))
* **deps:** bump github.com/docker/docker ([#46](https://github.com/clouddrove/smurf/issues/46))
* **deps:** bump github.com/pterm/pterm from 0.12.79 to 0.12.80 ([#34](https://github.com/clouddrove/smurf/issues/34))
* **deps:** bump k8s.io/apimachinery from 0.31.2 to 0.31.3 ([#32](https://github.com/clouddrove/smurf/issues/32))
* **deps:** bump helm.sh/helm/v3 from 3.16.2 to 3.16.3 ([#29](https://github.com/clouddrove/smurf/issues/29))
* **deps:** bump helm.sh/helm/v3 from 3.16.2 to 3.16.3 ([#19](https://github.com/clouddrove/smurf/issues/19))
* **deps:** bump k8s.io/client-go from 0.31.1 to 0.31.2 ([#16](https://github.com/clouddrove/smurf/issues/16))

### Feat

* Enhance smurf sdkr and smurf selm logging structure ([#229](https://github.com/clouddrove/smurf/issues/229))
* added install.sh ([#140](https://github.com/clouddrove/smurf/issues/140))

### Feat

* new release tag v1.1.1 ([#170](https://github.com/clouddrove/smurf/issues/170))
* Improved performance of docker image ([#153](https://github.com/clouddrove/smurf/issues/153))
* fixed docs code ([#145](https://github.com/clouddrove/smurf/issues/145))
* integrated -f flag in lint and template of smurf selm ([#136](https://github.com/clouddrove/smurf/issues/136))
* Working on smurf version command
* Added new command in smurf which is helm plugin install ([#127](https://github.com/clouddrove/smurf/issues/127))
* added flag for plan --destroy ([#126](https://github.com/clouddrove/smurf/issues/126))
* updated docker image tag and documentation ([#105](https://github.com/clouddrove/smurf/issues/105))
* updated naming convention
* update contributors url
* added major release ([#100](https://github.com/clouddrove/smurf/issues/100))
* updated social logo ([#90](https://github.com/clouddrove/smurf/issues/90))
* disable tests ([#88](https://github.com/clouddrove/smurf/issues/88))
* unit test logic and smurf improvement ([#62](https://github.com/clouddrove/smurf/issues/62))
* configured github action to deploy github pages ([#28](https://github.com/clouddrove/smurf/issues/28))
* updated permission
* added requirement.txt ([#27](https://github.com/clouddrove/smurf/issues/27))
* added dns name ([#26](https://github.com/clouddrove/smurf/issues/26))
* updated branch name in trigger
* added workflows ([#14](https://github.com/clouddrove/smurf/issues/14))
* Add initial Go module structure and foundational directories ([#1](https://github.com/clouddrove/smurf/issues/1))

### Fix

* fixed test in install_test.go ([#122](https://github.com/clouddrove/smurf/issues/122))

### Fmt

* improved naming ([#174](https://github.com/clouddrove/smurf/issues/174))



## What's Changed
* feat(selm): add diff to show what an upgrade would change by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/689
* feat(sdkr): keep the build cache in a registry and use BuildKit by default by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/688
* feat: add environments to smurf.yaml and plan several directories at once by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/691
* docs: prepare v1.5.0 and publish the docs for AI tools by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/692
* fix(selm): load only the requested chart from an OCI registry by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/693
* fix(selm): act on the chosen cluster and only on objects of the release by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/694
* fix(sdkr): push the image and to the registry the user named by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/696
* fix(stf): report failures and hide sensitive values by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/695
* fix(selm): judge a release by its workloads and match helm in more cases by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/697
* fix: keep file contents out of errors and repair the action on more runners by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/698
* feat: skip what did not change since a Git commit by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/699
* feat(sdkr): remove old images from a registry, except those in use by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/700
* refactor(sdkr): split the rules of the cleanup into small functions by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/701
* refactor: remove unused code and fix the old lint findings by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/702
* build(deps): use version 2 of the AWS library and lint the whole codebase by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/703
* fix(selm): do not call a crashing release healthy, and make status and failures readable by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/704
* fix(stf): do not print sensitive outputs by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/705
* fix(sdkr): build for platforms with a variant, and say each thing once by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/706
* fix(selm): keep --set values out of debug logs, and install past foreign objects by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/707
* refactor: split the last long functions, and let the linter reject new ones by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/708
* fix(selm): lint before provision deploys, and test whole lifecycles by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/710
* feat(stf): init, apply and destroy several directories in order by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/711
* feat(deploy): deploy several services with one command by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/712
* feat: show a plan or a Helm diff as a comment on the pull request by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/713
* docs: show how to handle several directories, services and comments by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/714
* test: split three long test functions by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/715
* feat(selm): add --dry-run, and make CI logs easier to read by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/716
* fix: show the whole error line in red, and keep CI logs in order by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/717
* feat(deploy): read the build settings from smurf.yaml by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/718
* feat(stf): exit code for drift, and --lock-timeout by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/719
* feat(selm): download the chart dependencies that are missing by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/720
* feat(deploy): show with --dry-run what would change by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/721
* fix(sdkr): keep images that GitHub does not delete by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/722
* build: make the Docker image and the binary smaller by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/723
* feat(stf): run OpenTofu instead of Terraform by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/724
* feat(deploy): deploy services in the order they need by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/725
* feat(selm): decrypt values files with SOPS by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/726
* feat(stf): save and apply the plans of several directories by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/727
* feat: send failed changes and drift to Slack by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/728
* feat(selm): patch a chart with Kustomize by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/729
* docs: tell AI agents about saved plans, SOPS and Kustomize by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/730
* feat(sdkr): push to any registry with the saved Docker login by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/731
* feat(selm): upgrade sooner, and take turns with another deploy by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/732
* feat(selm): warn about outdated CRDs, and update them on request by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/733
* feat(selm): run the tests of a release by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/734
* feat(deploy): deploy the pushed image by digest by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/735
* feat(stf): warn about deleted directories by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/736
* fix(selm): roll back with --atomic when pods crash after the upgrade by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/737
* test: simplify the test of the rollback by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/738
* docs: date the changelog of v1.5.0 by @clouddrove-ci in https://github.com/clouddrove/smurf/pull/739


**Full Changelog**: https://github.com/clouddrove/smurf/compare/v1.4.0...v1.5.0
