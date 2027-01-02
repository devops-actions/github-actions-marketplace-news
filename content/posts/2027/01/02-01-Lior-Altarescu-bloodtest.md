---
title: "BloodTest AI Eval Gate"
date: 2027-01-02 01:38:18 +00:00
tags:
  - "Lior-Altarescu"
  - GitHub Actions
draft: false
repo: "https://github.com/Lior-Altarescu/bloodtest"
marketplace: "https://github.com/marketplace/actions/bloodtest-ai-eval-gate"
version: "v0.6.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The GitHub Action BloodTest automates AI evaluation gate checks, comparing prompts and models to identify regressions before merging. It supports offline replay without requiring an API key, provides offline checks, and includes a CI feature to catch AI regressions in pull requests. The tool is user-friendly and can help developers ensure AI models do not regress across different configurations."
---


Version updated for **https://github.com/Lior-Altarescu/bloodtest** to version **v0.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bloodtest-ai-eval-gate) to find the latest changes.

## Action Summary

The GitHub Action BloodTest automates AI evaluation gate checks, comparing prompts and models to identify regressions before merging. It supports offline replay without requiring an API key, provides offline checks, and includes a CI feature to catch AI regressions in pull requests. The tool is user-friendly and can help developers ensure AI models do not regress across different configurations.

## What's Changed

# BloodTest AI Eval Gate v0.6.0

Try a privacy check or validate a JSON answer with a single CLI command. Both examples include synthetic recordings and run without model credentials.

## What's new

- `bloodtest init` now offers `--template privacy` and `--template json`. The returns example remains the default.
- CI summaries and HTML reports explain why a gate failed, including how many cases must pass, missing evidence, historical regressions and missing cost or latency data.
- Baseline errors distinguish unreadable files, malformed results and incompatible cases without printing private paths.
- [Five Promptfoo comparisons](https://github.com/Lior-Altarescu/bloodtest/blob/v0.6.0/docs/five-checks.md) show ten matching outcomes on isolated text checks. Custom scripts and model judges are outside that comparison.

## Try the Linux x86-64 CLI

Download the archive and SHA256SUMS from this release. Verify them in a fresh directory with a current authenticated GitHub CLI.

```bash
sha256sum --check SHA256SUMS
gh attestation verify bloodtest-linux-x86_64.tar.gz --repo Lior-Altarescu/bloodtest --signer-workflow Lior-Altarescu/bloodtest/.github/workflows/check.yml --source-ref refs/heads/main --source-digest 508908355026ea3fa10019c0fc059081afb7443e --deny-self-hosted-runners
tar -xzf bloodtest-linux-x86_64.tar.gz
./bloodtest --version
./bloodtest init orders --template privacy
./bloodtest ci orders/suite.yaml --replay orders/answers --privacy strict --out reports
```

Open `reports/report.html`. The original answer leaks a synthetic reference and the revised answer passes. The gate returns 0 for a pass, 1 for a policy failure and 2 for incomplete or invalid evidence.

## Use in GitHub Actions

After checking out your repository on Ubuntu 24.04 x86-64, point the Action at a reviewed suite and its recordings.

```yaml
- uses: Lior-Altarescu/bloodtest@508908355026ea3fa10019c0fc059081afb7443e # v0.6.0
  with:
    suite: evals/suite.yaml
    replay: evals/answers
```

The Action builds from source and needs network access during setup. Replay uses strict privacy by default. Keep raw recordings private. Live CLI calls can incur charges and Blood's TLS stack is unaudited.

[Interactive report](https://lior-altarescu.github.io/bloodtest/report.html) · [Full changes](https://github.com/Lior-Altarescu/bloodtest/compare/v0.5.0...v0.6.0)

