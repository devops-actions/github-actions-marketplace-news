---
title: Groundcase gate
date: 2026-12-29 00:46:18 +00:00
tags:
  - udqu
  - GitHub Actions
draft: false
repo: https://github.com/udqu/groundcase
marketplace: https://github.com/marketplace/actions/groundcase-gate
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Groundcase is an AI-driven tool that provides requirements-to-evidence traceability and helps automate tasks in engineering autonomous systems. It identifies gaps between requirements, tests, simulations, and inspections, ensuring the system's safety and reliability. The tool does not certify or approve anything but records decisions, analyses, and inspections only by a person from an interactive terminal.
---


Version updated for **https://github.com/udqu/groundcase** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/groundcase-gate) to find the latest changes.

## Action Summary

Groundcase is an AI-driven tool that provides requirements-to-evidence traceability and helps automate tasks in engineering autonomous systems. It identifies gaps between requirements, tests, simulations, and inspections, ensuring the system's safety and reliability. The tool does not certify or approve anything but records decisions, analyses, and inspections only by a person from an interactive terminal.

## What's Changed

First public release.

Groundcase checks that every requirement of an autonomous system is backed by current
evidence: tests and simulation campaigns pinned to the exact commit they ran on, plus
human-recorded analyses and inspections. A deterministic trace engine finds the gaps
(untested requirements, unmitigated hazards, failing or stale evidence). AI agent skills
review what a machine can't, and every claim they make must cite something checkable.
Decisions stay with people.

**Highlights**
- Requirements and hazards in StrictDoc, linked to pytest tests with `@pytest.mark.verifies`
- Evidence records with hashes; staleness when code or requirement wording changes
- Acceptance criteria checked against simulation campaign results
- Findings validator, frozen assessments, human-only decisions and inspections
- Safety-case diagram (Mermaid), CI gate (`--fail-on`), and a GitHub Action
- Agent skills: verification-gaps, requirements-audit, scenario-to-sim
- Domain packs for small UAS and mobile ground robots

**Start here:** the [stopbot tutorial](https://github.com/udqu/groundcase/blob/main/examples/tutorial/TUTORIAL.md),
about 90 minutes, covering every feature.

    pip install groundcase

Alpha: interfaces may change before 1.0. Groundcase prepares evidence and finds gaps;
it does not certify anything.
