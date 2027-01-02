---
title: "LM Release Evidence"
date: 2027-01-02 10:34:26 +00:00
tags:
  - "mathesonlj16-eng"
  - GitHub Actions
draft: false
repo: "https://github.com/mathesonlj16-eng/lm-release-evidence-action"
marketplace: "https://github.com/marketplace/actions/lm-release-evidence"
version: "v0.1.0-rc.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "LM Release Evidence is a GitHub Action that verifies the authenticity and integrity of release artifacts against an independently trusted manifest. It ensures that all expected artifacts match their SHA-256 digests and have valid provenance from a specified source and builder commit. The action provides a fail-closed result, ensuring that any unverified or mismatched artifacts block further processing in the release workflow."
---


Version updated for **https://github.com/mathesonlj16-eng/lm-release-evidence-action** to version **v0.1.0-rc.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lm-release-evidence) to find the latest changes.

## Action Summary

LM Release Evidence is a GitHub Action that verifies the authenticity and integrity of release artifacts against an independently trusted manifest. It ensures that all expected artifacts match their SHA-256 digests and have valid provenance from a specified source and builder commit. The action provides a fail-closed result, ensuring that any unverified or mismatched artifacts block further processing in the release workflow.

## What's Changed

Experimental Linux composite Action for GitHub.com. It checks each listed file against a trusted SHA-256 manifest and verifies pinned GitHub build provenance, then hands verified copies to your release job. If any listed file can't be verified, the step fails.

**Experimental preview:** independent human code review was deferred and remains unverified. The Action doesn't establish human approval or publish assets.

Read the [installation guide](https://github.com/mathesonlj16-eng/lm-release-evidence-action/blob/e441a8b33886ae3662698bb52ca3534a50dd4f14/README.md) and [security assumptions](https://github.com/mathesonlj16-eng/lm-release-evidence-action/blob/e441a8b33886ae3662698bb52ca3534a50dd4f14/SECURITY.md) first. Then, in a trusted job with `contents: read` and `attestations: read`, after obtaining the candidate files and the trusted manifest:

```yaml
- uses: mathesonlj16-eng/lm-release-evidence-action@e441a8b33886ae3662698bb52ca3534a50dd4f14 # v0.1.0-rc.1
  id: evidence
  with:
    manifest: trusted-manifest.json
    artifact-root: candidate
  env:
    GH_TOKEN: ${{ github.token }}
```

Use only the `verified-directory` output, and only on success. Keep it protected until your assets are uploaded. The manifest must be authenticated separately.

### Validation

- [33 Linux unit tests](https://github.com/mathesonlj16-eng/lm-release-evidence-action/actions/runs/53258896142) passed on this commit.
- [Signed tests](https://github.com/mathesonlj16-eng/lm-release-evidence-action/actions/runs/53258904582) passed on this commit: two valid cases passed, eight invalid cases blocked, and the handoff checks held.
- [Installation from a separate repository](https://github.com/mathesonlj16-eng/lm-release-evidence-fixture/actions/runs/53256721776) was tested at `64af15d`. Only documentation has changed since then.

[Report vulnerabilities privately](https://github.com/mathesonlj16-eng/lm-release-evidence-action/security/advisories/new). MIT, copyright 2027 LM Solutions.

