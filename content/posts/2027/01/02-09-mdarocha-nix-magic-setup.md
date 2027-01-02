---
title: "nix-magic-setup"
date: 2027-01-02 09:28:19 +00:00
tags:
  - "mdarocha"
  - GitHub Actions
draft: false
repo: "https://github.com/mdarocha/nix-magic-setup"
marketplace: "https://github.com/marketplace/actions/nix-magic-setup"
version: "v2.5.0"
dependentsNumber: "6"
actionType: "Composite"
actionSummary: "This GitHub Action automates the setup of Nix in a GitHub Actions workflow, including caching Nix derivations and other relevant configurations. It simplifies the process of managing Nix across repositories by bundling multiple setup steps into a single action. The action supports various cache backends, such as cachix/cachix-action and hestia, and provides options to free runner disk space, select specific steps, and configure additional settings like Cachix integration."
---


Version updated for **https://github.com/mdarocha/nix-magic-setup** to version **v2.5.0**.

- This action is used across all versions by **6** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nix-magic-setup) to find the latest changes.

## Action Summary

This GitHub Action automates the setup of Nix in a GitHub Actions workflow, including caching Nix derivations and other relevant configurations. It simplifies the process of managing Nix across repositories by bundling multiple setup steps into a single action. The action supports various cache backends, such as cachix/cachix-action and hestia, and provides options to free runner disk space, select specific steps, and configure additional settings like Cachix integration.

## What's Changed

## What's Changed
* New `determinate-online-features` input, `false` by default, for `nix-distribution: determinate`. It turns off telemetry and crash reports, logs out of FlakeHub after the install, and gets `nixpkgs` from the `nixpkgs-unstable` channel. This also stops the `HTTP error 401` warnings from `cache.flakehub.com` in jobs with `id-token: write`.
* Behavior change: jobs that use FlakeHub Cache or private flakes with Determinate Nix now have to set `determinate-online-features: true`.

**Full Changelog**: https://github.com/mdarocha/nix-magic-setup/compare/v2.4.0...v2.5.0

