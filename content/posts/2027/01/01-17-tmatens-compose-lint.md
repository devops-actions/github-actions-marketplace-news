---
title: compose-lint
date: 2027-01-01 17:39:42 +00:00
tags:
  - tmatens
  - GitHub Actions
draft: false
repo: https://github.com/tmatens/compose-lint
marketplace: https://github.com/marketplace/actions/compose-lint
version: v1.12.2
dependentsNumber: "5"
actionType: Composite
actionSummary: |
  **Purpose:** The compose-lint GitHub Action automates Docker Compose security scanning and linting. It catches potential vulnerabilities in `compose.yml` files, including privilege flaws, network exposure, supply-chain issues, and file leaks, and provides detailed explanations of findings. 
  
  **Functionality:** It checks for dangerous misconfigurations before they reach production by running a dry-run check. The action supports merging `compose.override.yml`, resolving environment variables from `.env`, following includes and extends directives, and handling privileged settings in overrides.
  
  **Key Capabilities:**
  - **Security Scanning:** Detects potential vulnerabilities in Docker Compose files.
  - **Dry Run Check:** Allows for testing without modifying the original file.
  - **Documentation:** Provides detailed explanations of each rule through a built-in pager.
  - **Comprehensive Rule Set:** Based on OWASP and CIS Docker Benchmark guidelines.
---


Version updated for **https://github.com/tmatens/compose-lint** to version **v1.12.2**.

- This action is used across all versions by **5** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/compose-lint) to find the latest changes.

## Action Summary

**Purpose:** The compose-lint GitHub Action automates Docker Compose security scanning and linting. It catches potential vulnerabilities in `compose.yml` files, including privilege flaws, network exposure, supply-chain issues, and file leaks, and provides detailed explanations of findings. 

**Functionality:** It checks for dangerous misconfigurations before they reach production by running a dry-run check. The action supports merging `compose.override.yml`, resolving environment variables from `.env`, following includes and extends directives, and handling privileged settings in overrides.

**Key Capabilities:**
- **Security Scanning:** Detects potential vulnerabilities in Docker Compose files.
- **Dry Run Check:** Allows for testing without modifying the original file.
- **Documentation:** Provides detailed explanations of each rule through a built-in pager.
- **Comprehensive Rule Set:** Based on OWASP and CIS Docker Benchmark guidelines.

## What's Changed


### Changed

- **The packages in the published image are updated.** `docker/wolfi-runtime.lock` is now `sha256:f59ad2d5…`; its diff since the previous release lists each package that moved.

### Fixed

- **CL-0005 no longer flags a port that its network binds to loopback.** A
  bridge network can set the default host address for published ports with
  the `com.docker.network.bridge.host_binding_ipv4` driver option. CL-0005 read
  the `ports:` entry only, so `"8080:80"` on a network that sets the option to
  `127.0.0.1` was reported as bound to all interfaces while Docker bound it to
  `127.0.0.1`. An entry with no host address is now not flagged when every
  network the service attaches to is defined in the file and sets the option
  to a literal IPv4 loopback address; a service with no `networks:` key is
  read as attached to `default`. Still flagged: an entry that names a wildcard
  address (`"0.0.0.0:8080:80"`), which overrides the option; a service that is
  also on a network without the option, because the address then depends on
  which network supplies the default gateway; an `external` network, whose
  options are not in the file; a non-bridge `driver`; and a value that is not
  an IPv4 loopback address, including a `${VAR}` with no default. Measured on
  Docker Engine 29.10.2 with Compose 5.5.0, and re-checked in CI by a new
  premise check. A variant file linted without the base file it is deployed
  with shows only its own networks, so lint files the way they are deployed;
  the rule page describes the limit. In the 11,111-file test corpus 11
  findings on 10 services in 3 files are no longer reported, all in variant
  files linted on their own, and no other finding changes (#1505).


