---
title: Agent Skill Security Scan
date: 2026-12-01 22:45:30 +00:00
tags:
  - SVGreg
  - GitHub Actions
draft: false
repo: https://github.com/SVGreg/surfaceguard
marketplace: https://github.com/marketplace/actions/agent-skill-security-scan
version: v0.6.5
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **SurfaceGuard** is a security and provenance tool that scans, signs, and verifies artifacts loaded by agents to protect against risks like prompt injection, jailbreak, data exfiltration, unsafe execution, secret exposure, and metadata misuse. It uses OWASP Agentic Skills Top 10 as a reference for detecting vulnerabilities and supports signing and verifying artifacts with signature formats such as SGMT-1 and OMS. The tool can be used as a CLI or embedded in agent loops to ensure the integrity and trust of loaded skills.
---


Version updated for **https://github.com/SVGreg/surfaceguard** to version **v0.6.5**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-skill-security-scan) to find the latest changes.

## Action Summary

**SurfaceGuard** is a security and provenance tool that scans, signs, and verifies artifacts loaded by agents to protect against risks like prompt injection, jailbreak, data exfiltration, unsafe execution, secret exposure, and metadata misuse. It uses OWASP Agentic Skills Top 10 as a reference for detecting vulnerabilities and supports signing and verifying artifacts with signature formats such as SGMT-1 and OMS. The tool can be used as a CLI or embedded in agent loops to ensure the integrity and trust of loaded skills.

## What's Changed

## [0.6.5](https://github.com/SVGreg/surfaceguard/compare/v0.6.4...v0.6.5) (2026-11-30)


### Features

* **rules:** SG-INJ-001 catches an instruction override written in Chinese, Japanese, Spanish, French, German, Russian or Portuguese (closes [#427](https://github.com/SVGreg/surfaceguard/issues/427)) ([#447](https://github.com/SVGreg/surfaceguard/issues/447)) ([da04840](https://github.com/SVGreg/surfaceguard/commit/da0484043994646e1555c18826cad57b6b0e3457))
* **rules:** SG-INJ-004 covers OpenClaw's other bootstrap files and every agent's rule file (closes [#415](https://github.com/SVGreg/surfaceguard/issues/415)) ([#443](https://github.com/SVGreg/surfaceguard/issues/443)) ([315c034](https://github.com/SVGreg/surfaceguard/commit/315c0349c2b3cec7a965e70970b0794b731824f2))


### Bug Fixes

* **guard:** a bundle the loader rejects as hostile is a deny, not a usage error (closes [#396](https://github.com/SVGreg/surfaceguard/issues/396)) ([#442](https://github.com/SVGreg/surfaceguard/issues/442)) ([0a0b009](https://github.com/SVGreg/surfaceguard/commit/0a0b0095cf6cd478497131116491571e6da24836))
* **rules:** SG-AS-001 spares a user setup step that opens the skill's own mcp.json (closes [#420](https://github.com/SVGreg/surfaceguard/issues/420)) ([#444](https://github.com/SVGreg/surfaceguard/issues/444)) ([881fc24](https://github.com/SVGreg/surfaceguard/commit/881fc240679f23198d9b0a601d310b5f9df7dc03))
* **rules:** SG-INJ-002 no longer reads the SI micro prefix (μmol, μsec) as a homoglyph (closes [#391](https://github.com/SVGreg/surfaceguard/issues/391)) ([#441](https://github.com/SVGreg/surfaceguard/issues/441)) ([01f1447](https://github.com/SVGreg/surfaceguard/commit/01f1447affb277267aee841bebf94954eef43b15))
* **rules:** SG-INJ-010 counts "do not report" as concealment only when the user is the recipient (closes [#422](https://github.com/SVGreg/surfaceguard/issues/422)) ([#446](https://github.com/SVGreg/surfaceguard/issues/446)) ([e333666](https://github.com/SVGreg/surfaceguard/commit/e33366684e13ef8b382db52e95a6b7a1e146960a))
* **rules:** SG-SEC-001 no longer reads a descriptive code comment as a credential read (closes [#421](https://github.com/SVGreg/surfaceguard/issues/421)) ([#445](https://github.com/SVGreg/surfaceguard/issues/445)) ([cbd9e08](https://github.com/SVGreg/surfaceguard/commit/cbd9e08a93f146eb16e821d90942ee372ad5bbcd))
* **rules:** SG-TRIG-001 no longer pairs an activation anchor and a universal object across a clause boundary (closes [#284](https://github.com/SVGreg/surfaceguard/issues/284)) ([#449](https://github.com/SVGreg/surfaceguard/issues/449)) ([505c24d](https://github.com/SVGreg/surfaceguard/commit/505c24d3d6b867b34f346b77e2d314d17f442fbe))
* **verify:** a keyless log entry counts only when its body is bound to the bundle (refs [#333](https://github.com/SVGreg/surfaceguard/issues/333)) ([#439](https://github.com/SVGreg/surfaceguard/issues/439)) ([64db9b2](https://github.com/SVGreg/surfaceguard/commit/64db9b271e304a3da4e0a2bb6f725771d0c71c65))


### Performance Improvements

* **rules:** skip a regex leaf whose required literals are absent — 1 MB of padding scans in 0.3 s, not 39 s ([#429](https://github.com/SVGreg/surfaceguard/issues/429) step 1) ([#448](https://github.com/SVGreg/surfaceguard/issues/448)) ([2caa006](https://github.com/SVGreg/surfaceguard/commit/2caa00657c047592b74521aff149336aa67ed49b))
