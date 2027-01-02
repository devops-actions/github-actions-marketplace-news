---
title: "qshift PQC scan"
date: 2027-01-02 02:32:39 +00:00
tags:
  - "qshiftlabs"
  - GitHub Actions
draft: false
repo: "https://github.com/qshiftlabs/qshift"
marketplace: "https://github.com/marketplace/actions/qshift-pqc-scan"
version: "v0.2.73"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "`qshift` is a post-quantum readiness scanner by QShift Labs. It identifies quantum-vulnerable and weak cryptography in code, provides replacements and grades it against CNSA 2.0. The action can also scan in the browser and generate reports with HTML, JSON, SARIF for GitHub code scanning, and CycloneDX CBOM."
---


Version updated for **https://github.com/qshiftlabs/qshift** to version **v0.2.73**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/qshift-pqc-scan) to find the latest changes.

## Action Summary

`qshift` is a post-quantum readiness scanner by QShift Labs. It identifies quantum-vulnerable and weak cryptography in code, provides replacements and grades it against CNSA 2.0. The action can also scan in the browser and generate reports with HTML, JSON, SARIF for GitHub code scanning, and CycloneDX CBOM.

## What's Changed

## What is new

**More files are read.** 58 new rules for network devices and for keys asked from a cloud. A project that keeps such files can get more findings, and a lower grade, than with 0.2.72.

- **Juniper Junos**: VPN and SSH settings, with braces or as `set` lines.
- **Fortinet FortiGate**: VPN settings with ML-KEM (`addke1` to `addke7`) and post-quantum preshared keys, TLS versions, administration settings.
- **Palo Alto Networks PAN-OS**: VPN crypto profiles and TLS versions, from an exported XML configuration or from `set` commands. In XML the profiles are judged only when a gateway or tunnel names one, so the factory profiles of a firewall without a VPN give nothing.
- **F5 BIG-IP** (`bigip.conf`, `.scf`): cipher rules with and without ML-KEM groups, SSL profiles, VPN settings.
- **MikroTik RouterOS** (`.rsc`): VPN settings, SSH, certificates. Passwords and secrets on a reported line are masked.
- **Google Cloud, Azure and AWS keys in JSON or YAML**: request bodies, Azure ARM templates and Bicep files, certificate policies, Config Connector and AWS controller resources.
- **AWS CloudFormation templates** in `.json` and `.template` files, next to the YAML ones.

Other JSON and XML files are not counted as scanned and give no findings.

To be checked, device configurations need the names `.conf`, `.cfg`, `.rsc`, `.scf` or, for Palo Alto, `.xml`.

## Verify

```
qshift verify checksums.txt.sig
```

