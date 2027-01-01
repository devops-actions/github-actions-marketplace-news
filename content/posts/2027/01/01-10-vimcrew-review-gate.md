---
title: VimCrew Review Gate
date: 2027-01-01 10:39:11 +00:00
tags:
  - vimcrew
  - GitHub Actions
draft: false
repo: https://github.com/vimcrew/review-gate
marketplace: https://github.com/marketplace/actions/vimcrew-review-gate
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  VimCrew Review Gate automates cross-vendor pull request reviews by leveraging different language models from vendors like Anthropic and OpenAI. It ensures that two independent reviewers with differing model families agree on the PR's quality before allowing it to be merged. The action provides a summary comment, inline comments for blocking findings, and a job summary, making it easy to identify and address issues in pull requests without manually reviewing multiple models.
---


Version updated for **https://github.com/vimcrew/review-gate** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vimcrew-review-gate) to find the latest changes.

## Action Summary

VimCrew Review Gate automates cross-vendor pull request reviews by leveraging different language models from vendors like Anthropic and OpenAI. It ensures that two independent reviewers with differing model families agree on the PR's quality before allowing it to be merged. The action provides a summary comment, inline comments for blocking findings, and a job summary, making it easy to identify and address issues in pull requests without manually reviewing multiple models.

## What's Changed

## Review Gate for GitLab.com

Run two independent reviewers on a merge request and get a single summary and a commit status tied to the reviewed SHA. The [GitLab setup guide](https://github.com/vimcrew/review-gate/blob/v1.2.0/gitlab/README.md) includes a [CI job pinned to the container digest](https://github.com/vimcrew/review-gate/blob/v1.2.0/gitlab/review-gate.gitlab-ci.yml).

- Use a detached merge request pipeline with protected source and target branches in the same GitLab.com project. Keep the CI configuration under maintainer control.
- Require successful pipelines in your merge policy to enforce the result. A skipped job does not block a merge.
- Findings appear in the summary. Forks, self-managed GitLab and inline comments are outside this release.

GitHub users can select `vimcrew/review-gate@v1.2.0` or pin the full release commit. The floating `v1` tag stays on v1.1.0.

## Before enabling the job

Your runner sends review material to the model providers you configure using your accounts. The free GitLab job automatically attempts to send usage statistics, including project and namespace IDs and names even for private projects. The statistics batch excludes code, prompts, finding text and credentials. A delivery failure leaves the review result unchanged.

Read the [privacy notice](https://github.com/vimcrew/review-gate/blob/v1.2.0/PRIVACY.md) and [image license](https://github.com/vimcrew/review-gate/blob/v1.2.0/EULA.md) and share the notice with affected contributors before the first run.

