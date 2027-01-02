---
title: "Groundcase gate"
date: 2027-01-02 02:45:24 +00:00
tags:
  - "udqu"
  - GitHub Actions
draft: false
repo: "https://github.com/udqu/groundcase"
marketplace: "https://github.com/marketplace/actions/groundcase-gate"
version: "v0.2.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The Groundcase GitHub Action automates the process of generating requirements-to-evidence traceability, identifying gaps in verification, and supporting AI agent skills for engineering autonomous systems. It helps engineers assess the adequacy of their requirements by linking them to hazards mitigated, testing, simulations, and evidence records. The tool never certifies or releases anything but focuses on providing a deterministic analysis of where verification gaps exist and how they can be addressed."
---


Version updated for **https://github.com/udqu/groundcase** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/groundcase-gate) to find the latest changes.

## Action Summary

The Groundcase GitHub Action automates the process of generating requirements-to-evidence traceability, identifying gaps in verification, and supporting AI agent skills for engineering autonomous systems. It helps engineers assess the adequacy of their requirements by linking them to hazards mitigated, testing, simulations, and evidence records. The tool never certifies or releases anything but focuses on providing a deterministic analysis of where verification gaps exist and how they can be addressed.

## What's Changed

Evidence rests on things nobody tests. This release makes them visible, and makes the rules
themselves tamper-evident.

**Assumptions.** Write down what evidence rests on (a floor's friction, how fast the brakes
act) as `[ASSUMPTION]` items bound to the files that embody them, and link requirements to them.
An assumption nobody has validated is a visible gap naming what rests on it. Evidence goes
stale when an assumption it rests on is reworded or its bound files change, and the report
says which.

**Locked basis.** `groundcase lock` fingerprints the rules: every requirement, hazard and
assumption, the case configuration, and files such as a simulator. Any later difference is a
high `BASIS_CHANGED` gap naming what changed, so a gate can't be passed by quietly weakening
the rules.

**Groundcase assesses itself.** Its own hazards and requirements, linked to its test suite,
gate every push. Doing so found and fixed real problems: shared test fixtures weren't a
dependency of test evidence, a case inside its own repository counted its output as system
changes, and records made within one second could be taken in the wrong order.

**Upgrading:** run `groundcase grammar requirements` in an existing case to use assumptions.
New in the tutorial: chapter 13, "What the evidence rests on".

Full list: [CHANGELOG.md](https://github.com/udqu/groundcase/blob/main/CHANGELOG.md)

    pip install --upgrade groundcase
