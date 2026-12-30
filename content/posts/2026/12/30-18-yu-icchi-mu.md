---
title: mu action
date: 2026-12-30 18:45:54 +00:00
tags:
  - yu-icchi
  - GitHub Actions
draft: false
repo: https://github.com/yu-icchi/mu
marketplace: https://github.com/marketplace/actions/mu-action
version: mu/v0.0.14
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates Terraform pull request management by automatically running `terraform plan` for projects whose files have changed, providing detailed comments with colored diffs, applying plans directly from comments, and managing project locks. The action supports features such as required approvals before apply, commit statuses, encryption of plan files, and masking sensitive values, ensuring secure and efficient Terraform workflows.
---


Version updated for **https://github.com/yu-icchi/mu** to version **mu/v0.0.14**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mu-action) to find the latest changes.

## Action Summary

This GitHub Action automates Terraform pull request management by automatically running `terraform plan` for projects whose files have changed, providing detailed comments with colored diffs, applying plans directly from comments, and managing project locks. The action supports features such as required approvals before apply, commit statuses, encryption of plan files, and masking sensitive values, ensuring secure and efficient Terraform workflows.

## What's Changed

Branch protection can now require that everything is applied before a pull request is merged, and `mu plan` no longer has to wait for reviews. A pull request can no longer change the conditions for its own `mu apply`, and only people with write access can run commands. Several of these changes can affect existing setups, so read the next section before you upgrade. If you use `yu-icchi/mu@v0`, you already get this version.

## Before you upgrade

- **Commit the config file to the default branch.** `mu apply` now reads the settings under `apply` from there, and applies nothing if the file does not exist, for example because the workflow generates it. A change of `require_approvals` takes effect once it is merged into the default branch. Projects that only another branch has need as many approvals as the strictest project on the default branch. (#50)
- **Check who comments commands.** Only people with write access can run them. People with read or triage access can no longer run `mu plan` or anything else except `mu help`, and neither can bots of GitHub Apps. Other tools have to comment with the token of a user who has write access. (#51)
- **Run `mu plan` again on open pull requests.** Plans saved by v0.0.13 or earlier are not applied, because mu cannot tell which commit of the base branch they were made with. (#53)
- **Grant `checks: read` to the job.** mu uses it to find out why GitHub blocks a merge. `mu apply`, `mu import` and `mu state rm` need it on pull requests that are blocked. The [workflow in the README](https://github.com/yu-icchi/mu/blob/v0.0.14/README.md#workflow) has it. (#52)
- **`mu plan` comments now run before reviews and on drafts.** Before, they ran only when GitHub allowed merging the pull request. If you relied on that, read the code of a pull request before you comment `mu plan`, since Terraform can run code during the plan. (#52)
- **Expect new pending statuses.** Pull requests show `mu/apply` and `mu/apply: <project>` as pending until they are applied. They block nothing unless you make `mu/apply` required. (#52)

## Security

- A pull request can no longer lower its own `require_approvals`. Before, `mu apply` read the number from the config file of the pull request. (#50)
- mu checks the write access of everyone who comments a command. Before, only the condition in the workflow limited who could run commands, and members and collaborators can have read access only. (#51)

## Plan and apply

- New status `mu/apply` for the whole pull request. It succeeds when every changed project is applied or has no changes, and when no project is changed. Make it required to keep pull requests from being merged before the apply. `mu apply` still runs when only this status blocks the merge. See [Merge only after the apply](https://github.com/yu-icchi/mu/blob/v0.0.14/README.md#merge-only-after-the-apply). It does not work with merge queues. (#52)
- `mu apply` refuses a plan if the base branch changed files of the project after the plan, and comments which ones. Before, it applied the old plan, so what was applied was not what would be merged. Set `apply.require_undiverged: false` to turn this off for a project. (#53)
- Set `apply.require_mergeable: false` to apply a project although GitHub does not allow merging the pull request yet. A pull request with conflicts is never applied. (#52)
- When a command does not run because of the state of the pull request, mu comments the reasons, such as a missing review or check. Before, the job only failed with `conflict: <state>`. (#52)

## Bug fixes

- Commenting `mu apply` again after everything was applied no longer changes the status of the projects to failed. (#52)

**Full changelog**: https://github.com/yu-icchi/mu/compare/v0.0.13...v0.0.14

