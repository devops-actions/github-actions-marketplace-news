---
title: peek-quantum
date: 2026-12-31 17:39:01 +00:00
tags:
  - xmpuspus
  - GitHub Actions
draft: false
repo: https://github.com/xmpuspus/peek-quantum
marketplace: https://github.com/marketplace/actions/peek-quantum
version: v0.6.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks whether an application supports post-quantum key exchange and verifies if a server accepts it. It tests command execution, container images, and SSH connections to identify issues related to quantum-resistant cryptography. The action helps developers ensure their applications are secure against potential vulnerabilities from quantum computers.
---


Version updated for **https://github.com/xmpuspus/peek-quantum** to version **v0.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/peek-quantum) to find the latest changes.

## Action Summary

This GitHub Action checks whether an application supports post-quantum key exchange and verifies if a server accepts it. It tests command execution, container images, and SSH connections to identify issues related to quantum-resistant cryptography. The action helps developers ensure their applications are secure against potential vulnerabilities from quantum computers.

## What's Changed

# Peek Quantum 0.6.0

[Check the script and bundle](https://github.com/xmpuspus/peek-quantum/blob/v0.6.0/docs/upgrade.md) before first use. The versioned Minisign 2 list covers `peek.sh` and `peek-quantum.mcpb`. Check the public key through an independent channel.

```text
untrusted comment: minisign2 public key 0136AD9F01BC7E8A
U0yKfrwBn602AS+kXn1eO0fKosHkf9QGPDAZt7W94TffqqKSbeC+uhKw
```

- Use the optional toolkit for a fresh HTTPS response from a trusted application test. Save a private JSON report and a CycloneDX inventory.
- Try the local Python example and [signed upgrade rehearsal](https://github.com/xmpuspus/peek-quantum/blob/v0.6.0/docs/session.md).
- Keep using the shell command and TSV reports. Only the optional session tools need Python.

[PR 11](https://github.com/xmpuspus/peek-quantum/pull/11) added the toolkit and release checks. [PR 12](https://github.com/xmpuspus/peek-quantum/pull/12) split the Linux, macOS and container tests into separate jobs. All three must pass before packaging.

Use the GitHub build record to check the toolkit archive and file inventory. The publisher signature covers the original pair of upgrade files only.

## Check the build independently

Use a signed-in GitHub CLI. These commands download six files into a new folder. They check all six against the release and five against the build on main. Check the [publisher signature](https://github.com/xmpuspus/peek-quantum/blob/v0.6.0/docs/upgrade.md#check-with-a-pinned-minisign-key) separately.

```sh
(
set -eu
repo=xmpuspus/peek-quantum
commit=2e1ca162e35eac4451cc77b1334648d7c55511db
tag=v0.6.0
folder=$(mktemp -d)
unset CDPATH
cd "$folder"
test "$(gh api "repos/$repo/commits/$tag" --jq .sha)" = "$commit"
gh release verify "$tag" -R "$repo"
gh release download "$tag" -R "$repo" --pattern '*'
for file in peek.sh peek-quantum.mcpb peek-quantum-0.6.0.sha256 peek-quantum-0.6.0.sha256.minisig2 peek-quantum-0.6.0.tar peek-quantum-0.6.0.cdx.json; do
  gh release verify-asset "$tag" "$file" -R "$repo" || exit 1
done
for file in peek.sh peek-quantum.mcpb peek-quantum-0.6.0.sha256 peek-quantum-0.6.0.tar peek-quantum-0.6.0.cdx.json; do
  gh attestation verify "$file" --repo "$repo" --source-digest "$commit" --source-ref refs/heads/main \
    --limit 1000 --signer-workflow "$repo/.github/workflows/test.yml" || exit 1
done
pwd
)
```

## Read the result

Use a new private report folder outside your repository. Accept a result only when the report and exit code agree. Interim responses and groups outside the session table give STOP. The test needs a final HTTP response.

In [some Linux tests](https://github.com/xmpuspus/peek-quantum/actions/runs/52771294024/job/163386491456), `sh peek.sh all` saw a hybrid connection but could not check each process. It returned `STOP`. In that case, the result for the whole command is unknown.

In one [macOS test](https://github.com/xmpuspus/peek-quantum/actions/runs/52886045565/job/163726351347), Control-C during startup ended the process with SIGINT. The same test passed on rerun. Treat an interrupted check as incomplete.

[Release commit](https://github.com/xmpuspus/peek-quantum/commit/2e1ca162e35eac4451cc77b1334648d7c55511db) · [Tests and signed build records](https://github.com/xmpuspus/peek-quantum/actions/runs/52891254546) · [Changes](https://github.com/xmpuspus/peek-quantum/pull/12)

