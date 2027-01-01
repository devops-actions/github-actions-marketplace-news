---
title: Hushhound Git Secret Scanner
date: 2027-01-01 17:56:54 +00:00
tags:
  - shizukaprotect
  - GitHub Actions
draft: false
repo: https://github.com/shizukaprotect/hushhound
marketplace: https://github.com/marketplace/actions/hushhound-git-secret-scanner
version: v0.21.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  hushhound is a GitHub Action designed to find API keys, tokens, private keys, and `.env` files in your repository, its git history, and the commit you're about to make. It uses 274 rules plus a machine-learning classifier to detect secrets more effectively than gitleaks, with up to 2.1 times the detection rate. The action is available as both an executable binary and a GitHub Action, making it easy to integrate into your development workflows for enhanced security.
---


Version updated for **https://github.com/shizukaprotect/hushhound** to version **v0.21.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hushhound-git-secret-scanner) to find the latest changes.

## Action Summary

hushhound is a GitHub Action designed to find API keys, tokens, private keys, and `.env` files in your repository, its git history, and the commit you're about to make. It uses 274 rules plus a machine-learning classifier to detect secrets more effectively than gitleaks, with up to 2.1 times the detection rate. The action is available as both an executable binary and a GitHub Action, making it easy to integrate into your development workflows for enhanced security.

## What's Changed


A plan for what to do after a leak, and fewer missed secrets. No option or config changes. JSON reports get a
new field and CSV reports a new last column, and projects that were clean may get new findings.

Several of these were suggested by @its-harsh-here and @freadfer in the
[feedback discussion](https://github.com/orgs/community/discussions/216799).

### Added
- `history` lists the other files a secret was added to, since it has to be removed from all of them: `also in` in
  the text report, `also_in` in JSON and as a last column in CSV, a count in the other formats.
- Passwords in YAML on the line below their name are found: `password: |` with the value under it, and
  `name: DB_PASSWORD` above `value: …`, as in Kubernetes manifests.
- Keys written in hex, percent-encoded in a URL, or encoded in base64 up to three times are decoded. JSON has
  `hex` and `url` as new values of `encoding`.
- A key split into two string literals is also found if the line ends in a backslash, if the operator starts the
  next line, and, for keys with a format of their own, if there is no operator at all.
- `--ml all` says on standard error how many false alarms to expect.
- `hushhound fix` plans what to do about the secrets in the files and the history, the most urgent first: where
  each one is, whether it was pushed, how to revoke it at its provider, and what to do about the commit. It changes
  nothing.

### Documentation
- The macOS binaries are not signed or notarized; the README says what to do if macOS blocks one. @murasanca tested
  0.20.0 on a Mac with Apple silicon.


### Verify a download
```sh
sha256sum --check --ignore-missing SHA256SUMS
gh attestation verify hushhound_0.21.0_linux_amd64.tar.gz --repo shizukaprotect/hushhound
```

