---
title: yoriwake
date: 2026-12-29 10:58:20 +00:00
tags:
  - zeuspizza
  - GitHub Actions
draft: false
repo: https://github.com/zeuspizza/yoriwake-action
marketplace: https://github.com/marketplace/actions/yoriwake
version: v0.14.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action automates running yoriwake, a code coverage tool, in GitHub Actions. It restores the coverage map from cache and fetches history selection needs based on the event type. The action runs Gradle or Maven with flags from the event, summarizes the job run details, and pushes to the default branch run every test while saving the map. On pull requests and merge queue runs, it restores the map and selects tests based on the provided flags.
---


Version updated for **https://github.com/zeuspizza/yoriwake-action** to version **v0.14.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/yoriwake) to find the latest changes.

## Action Summary

The GitHub Action automates running yoriwake, a code coverage tool, in GitHub Actions. It restores the coverage map from cache and fetches history selection needs based on the event type. The action runs Gradle or Maven with flags from the event, summarizes the job run details, and pushes to the default branch run every test while saving the map. On pull requests and merge queue runs, it restores the map and selects tests based on the provided flags.

## What's Changed

For yoriwake `0.14.0`.

### New

- **Merge queues:** with `merge_group` among the workflow's events, a queue entry's run now selects like a pull request's. Before, it ran every test. To keep the queue as a gate that runs every test, list its branches in the build: [In a merge queue](https://github.com/zeuspizza/yoriwake-action/blob/v0.14.0/README.md#in-a-merge-queue).
- **`isolated-capture-forks`:** how many test JVMs may run at the same time while an isolated recording is made, a count or `cores`. Off by default, since tests that share a database or a port can fail when they run at once.

### Upgrading

- Set the action to `v0.14.0` and the plugin to `0.14.0` together.
- If your workflow already runs on `merge_group`, that run now leaves tests out. In a private repository it needs `pull-requests: read`, to see the label that asks for a full run; without it the run records every test.
- Do not purge the cache: the map format stays at 7, and the cache key is unchanged.
- yoriwake `0.13.0` can leave out a test that should run, in the cases [the release page of 0.14.0](https://github.com/zeuspizza/yoriwake/releases/tag/v0.14.0) lists. They are fixed in the plugin, so upgrade it too.
- The job summary's figure for failures without a link is measured again, with yoriwake 0.14.0: 60 of 4,054, 49 of them in one project.

