---
title: "Setup FastSpice circuit simulator"
date: 2027-01-01 23:40:46 +00:00
tags:
  - "xuio"
  - GitHub Actions
draft: false
repo: "https://github.com/xuio/setup-fastspice"
marketplace: "https://github.com/marketplace/actions/setup-fastspice-circuit-simulator"
version: "v1.3.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action automates the simulation of LTspice-compatible circuit netlists using FastSpice, a command-line tool for simulating electronic circuits. It ensures reproducible simulations by using pinned releases and SHA-256 checksums. The action supports running simulations on pull requests, with the ability to specify the number of jobs (`jobs`) to run concurrently. It also allows for local file references in simulation directives and handles different file extensions (.net or .cir). Simulation failures cause job failures, and users can check design limits by comparing measurements against expected outputs. The action is compatible with Linux and macOS runners, as well as Windows x86-64-v3 and arm64, and supports Docker for building and running a non-root CLI image."
---


Version updated for **https://github.com/xuio/setup-fastspice** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-fastspice-circuit-simulator) to find the latest changes.

## Action Summary

This GitHub Action automates the simulation of LTspice-compatible circuit netlists using FastSpice, a command-line tool for simulating electronic circuits. It ensures reproducible simulations by using pinned releases and SHA-256 checksums. The action supports running simulations on pull requests, with the ability to specify the number of jobs (`jobs`) to run concurrently. It also allows for local file references in simulation directives and handles different file extensions (.net or .cir). Simulation failures cause job failures, and users can check design limits by comparing measurements against expected outputs. The action is compatible with Linux and macOS runners, as well as Windows x86-64-v3 and arm64, and supports Docker for building and running a non-root CLI image.

## What's Changed

Install the checksum-verified FastSpice 1.3.0 CLI in GitHub Actions. Linux x64 and Apple silicon runners now get the Windows IBIS-AMI helper alongside the simulator. To use Windows models on these hosts, install Wine separately.

[Workflow example](https://github.com/xuio/setup-fastspice#simulate-a-directory-on-every-pull-request) · [Five tested runner targets](https://github.com/xuio/setup-fastspice/actions/runs/53134974427) · [FastSpice 1.3.0 release notes](https://github.com/xuio/fastspice/releases/tag/v1.3.0)
