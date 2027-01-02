---
title: "OpenTelemetry for GitHub Workflows, Jobs and Steps"
date: 2027-01-02 10:32:04 +00:00
tags:
  - "plengauer"
  - GitHub Actions
draft: false
repo: "https://github.com/plengauer/Thoth"
marketplace: "https://github.com/marketplace/actions/opentelemetry-for-github-workflows-jobs-and-steps"
version: "v5.71.0"
dependentsNumber: "14"
actionType: "Composite"
actionSummary: "This GitHub Action automates the collection of OpenTelemetry traces, metrics, and logs from shell scripts and GitHub workflows. It provides automatic context propagation via HTTP and auto-instrumentation of various commands, including those used in GitHub Actions. The action is installable via Debian or RPM packages and can be used for workflow-level and job-level instrumentation."
---


Version updated for **https://github.com/plengauer/Thoth** to version **v5.71.0**.

- This action is used across all versions by **14** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/opentelemetry-for-github-workflows-jobs-and-steps) to find the latest changes.

## Action Summary

This GitHub Action automates the collection of OpenTelemetry traces, metrics, and logs from shell scripts and GitHub workflows. It provides automatic context propagation via HTTP and auto-instrumentation of various commands, including those used in GitHub Actions. The action is installable via Debian or RPM packages and can be used for workflow-level and job-level instrumentation.

## What's Changed

## What's Changed
* Fix remaining MegaLinter findings (actionlint, zizmor, shfmt) by @plengauer in https://github.com/plengauer/Thoth/pull/4883
* Add bun auto-injection (fixes missing claude-code-action instrumentation) by @plengauer in https://github.com/plengauer/Thoth/pull/4894
* Update opentelemetry-js monorepo by @plengauer in https://github.com/plengauer/Thoth/pull/4850
* Reset commit statuses at the start of CI by @plengauer in https://github.com/plengauer/Thoth/pull/4914
* Optimize test by @plengauer in https://github.com/plengauer/Thoth/pull/4917
* Fix null bytes in log of workflow-level instrumentation in finally job by @plengauer in https://github.com/plengauer/Thoth/pull/4911
* Keep the injection wrapper out of the reported node subprocess commandline by @plengauer in https://github.com/plengauer/Thoth/pull/4909
* Mute checkov CKV_GHA_7 for automatically deployed trace context inputs by @plengauer in https://github.com/plengauer/Thoth/pull/4920
* Move to github actions token by @plengauer in https://github.com/plengauer/Thoth/pull/4711
* Mute error when a shebang is not readable by @plengauer in https://github.com/plengauer/Thoth/pull/4924
* Fix monitor_changelog agentic workflow compile errors by @plengauer in https://github.com/plengauer/Thoth/pull/4929
* Keep the instrumentation debian out of reach of apt cache cleaners by @plengauer in https://github.com/plengauer/Thoth/pull/4910
* Mute exec spans when internals are muted by @plengauer in https://github.com/plengauer/Thoth/pull/4925
* Update Demo injection_shebang by @plengauer in https://github.com/plengauer/Thoth/pull/4900
* Update Demo injection_deep_java by @plengauer in https://github.com/plengauer/Thoth/pull/4905
* Align step span names between job-level and workflow-level instrumentation by @plengauer in https://github.com/plengauer/Thoth/pull/4928
* Update softprops/action-gh-release action to v3.1.0 by @plengauer in https://github.com/plengauer/Thoth/pull/4926
* Update ghcr.io/plengauer/opentelemetry-github-workflow-instrumentation-runner Docker tag to v5.70.0 by @plengauer in https://github.com/plengauer/Thoth/pull/4927
* Adopt PRs of the previous renovate account and commit as github-actions[bot] by @plengauer in https://github.com/plengauer/Thoth/pull/4936
* Preserve Renovate markers on deployed instrumentation pins by @plengauer in https://github.com/plengauer/Thoth/pull/4873
* Identify GitHub agent runtimes by environment markers, not job names by @plengauer in https://github.com/plengauer/Thoth/pull/4933
* Propagate TRACESTATE and skip invalid span contexts in Java subprocess injection by @plengauer in https://github.com/plengauer/Thoth/pull/4934
* Update Demo injection_deep_gradle by @plengauer in https://github.com/plengauer/Thoth/pull/4908
* Update Demo context_propagation_http_wget by @plengauer in https://github.com/plengauer/Thoth/pull/4907
* Update Demo injection_child by @plengauer in https://github.com/plengauer/Thoth/pull/4898
* Update Demo context_propagation_http_curl by @plengauer in https://github.com/plengauer/Thoth/pull/4897
* Update alpine Docker tag to v3.25.1 by @plengauer in https://github.com/plengauer/Thoth/pull/4915
* Add dynatrace dashboard renovate by @plengauer in https://github.com/plengauer/Thoth/pull/4937
* Update otel/opentelemetry-collector-contrib Docker tag to v0.167.0 by @plengauer in https://github.com/plengauer/Thoth/pull/4890
* Onboard actions by @plengauer in https://github.com/plengauer/Thoth/pull/4943
* Declare the broker token permissions in the Renovate workflow by @plengauer in https://github.com/plengauer/Thoth/pull/4945
* Update Test Images by @plengauer in https://github.com/plengauer/Thoth/pull/4861
* Pin autotriage token broker to latest tag (v0.1.1) by @plengauer in https://github.com/plengauer/Thoth/pull/4948
* Run finally-job workflow instrumentation from the job shutdown by @plengauer in https://github.com/plengauer/Thoth/pull/4942
* Resolve job environment with a single GraphQL query by @plengauer in https://github.com/plengauer/Thoth/pull/4941
* Reduce GitHub API calls: drop variable settings, paginate without HEAD by @plengauer in https://github.com/plengauer/Thoth/pull/4940
* Minimize job-level instrumentation env by @plengauer in https://github.com/plengauer/Thoth/pull/4939
* Continue Renovate traces: hide the context comment, register API pushes, sudo-free cache_save by @plengauer in https://github.com/plengauer/Thoth/pull/4935


**Full Changelog**: https://github.com/plengauer/Thoth/compare/v5.70.0...v5.71.0

<!-- traceparent=00-088802643b584a04390ed02c77ab62f9-a5d013b07cdbbfb1-01 -->
