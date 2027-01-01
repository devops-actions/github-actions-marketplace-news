---
title: ocppconform
date: 2027-01-01 11:15:17 +00:00
tags:
  - parijat1222q
  - GitHub Actions
draft: false
repo: https://github.com/parijat1222q/ocppconform
marketplace: https://github.com/marketplace/actions/ocppconform
version: v2.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The ocppconform GitHub Action runs conformance tests on charge points against various versions of OCPP (2.0.1, 2.1, and 1.6), providing detailed reports of each case's outcome, including WebSocket frames. It allows users to install and run the suite from their own machine without needing an account or OCTT subscription, with PICS-driven case selection built in. The tool helps identify bugs and ensures that charge points meet OCPP standards by running through all documented test cases with injected faults.
---


Version updated for **https://github.com/parijat1222q/ocppconform** to version **v2.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ocppconform) to find the latest changes.

## Action Summary

The ocppconform GitHub Action runs conformance tests on charge points against various versions of OCPP (2.0.1, 2.1, and 1.6), providing detailed reports of each case's outcome, including WebSocket frames. It allows users to install and run the suite from their own machine without needing an account or OCTT subscription, with PICS-driven case selection built in. The tool helps identify bugs and ensures that charge points meet OCPP standards by running through all documented test cases with injected faults.

## What's Changed

# ocppconform 2.0.0

A major version because a documented exit code changed: a pipeline that read 4 for a failed
restore now reads 2. Nothing about what the suite measures changed with it.

## What is new

### Exit statuses answer one question

0 the run completed and every case passed, 1 it completed and at least one case failed, 2 the
run cannot say what the device did (the station was lost, an instrument of the suite failed, a
restore step raised, the declaration refused it, or the pre-certification verdict is
INCONCLUSIVE), 3 nothing ran, 5 the baseline comparison found a regression.

### A case the station abandoned is not a pass

A case whose station went away is `station_lost` when its own checks held and a FAIL when one of
them did not: a case that asserted the station would come back and watched it not come back has a
finding, and reporting that as "measured nothing" was a false pass with better manners.

### An instrument of the suite failing is our defect, filed as ours

When the suite's own instrument fails - a schema check, a certificate check, an OCMF check - the
case is `instrument_failed`, the instrument and its action are named, and a pre-certification
report over such a run is INCONCLUSIVE rather than red on the device.

### A case cut off by an explicit cap says the cap stopped it

`--case-timeout 60` against a case that declares 240 s used to report "case did not finish within
60s", which reads as a station that stalled. It now says the case declares 240 s and this run
capped it at 60 s.

### Direct CSMS calls in the 2.1 cases go through `ctx.send`

A station refusing a CSMS request reaches the case as a payload it can assert on, instead of a
raised `CallErrorResponse` the runner files as our own code failing. 88 of the 90 direct calls are
converted; the two that remain are the i_tariff cases whose own assertion is the raised CALLERROR.

## What changed for an existing user

- A failing restore exits 2. 1.4.0, which is published, exits 4 for it.
- A case the station abandoned is no longer filed as an error with no verdict.

## Install

```bash
pip install https://github.com/parijat1222q/ocppconform/releases/download/v2.0.0/ocppconform-2.0.0-py3-none-any.whl
```

Or from PyPI, or from the tag:

```bash
pip install ocppconform
pip install "ocppconform @ git+https://github.com/parijat1222q/ocppconform@v2.0.0"
```

`uses: parijat1222q/ocppconform@v1` moves to this release on its own.

