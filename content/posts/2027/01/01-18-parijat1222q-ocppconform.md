---
title: ocppconform
date: 2027-01-01 18:53:52 +00:00
tags:
  - parijat1222q
  - GitHub Actions
draft: false
repo: https://github.com/parijat1222q/ocppconform
marketplace: https://github.com/marketplace/actions/ocppconform
version: v2.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `ocppconform` automates the testing of OCPP 2.0.1, 2.1, and 1.6 charge points by simulating a Charge Point Service Management System (CSMS) and running predefined test cases through an Open Charging Company Alliance (OCA) test suite. It reports whether each case passes or fails, providing WebSocket frames for each test case. The action is designed to be run on your own machine without requiring an OCTT subscription or additional API integrations.
---


Version updated for **https://github.com/parijat1222q/ocppconform** to version **v2.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ocppconform) to find the latest changes.

## Action Summary

The GitHub Action `ocppconform` automates the testing of OCPP 2.0.1, 2.1, and 1.6 charge points by simulating a Charge Point Service Management System (CSMS) and running predefined test cases through an Open Charging Company Alliance (OCA) test suite. It reports whether each case passes or fails, providing WebSocket frames for each test case. The action is designed to be run on your own machine without requiring an OCTT subscription or additional API integrations.

## What's Changed

# ocppconform 2.0.1

A patch release because cases could fail on a loaded machine, and in three places pass when
they should have failed. Nothing was loosened: no case was removed, no assertion was relaxed,
and no check lost its citation.

## What is fixed

### Nineteen cases wait for the message they are about

A case that asks the station for something and then reads the answer after a fixed pause is
measuring its own patience. Under concurrency the message it is waiting for can land after the
read, and the case reports the station for something the station did correctly. Each of these
now waits for the message itself, with the deadline the document implies rather than a sleep:

- `TC_K_125_CS`, `TC_R_104_CS` - the Report the station sends after `GetChargingProfiles` and
  `GetDERControl`, matched by the requestId the case sent.
- `TC_K_52_CS`, `TC_K_103_CS`, `TC_K_109_CS`, `TC_K_129_CS` - the `ReportChargingProfiles`.
- `TC_N_105_CS`, `TC_N_106_CS`, `TC_N_109_CS`, `TC_N_108_CS` - the stream the station opens,
  its first message, and its close.
- `TC_B_02_CS` - the Accepted boot and the connector statuses step 17 names.
- `TC_B_24_CS` - the `RemoteReset` boot and the connector status behind it.
- `TC_B_27_CS` - the Ended event that answers an EVSE reset.
- `TC_I_116_CS` - the `TariffChanged` event.
- `TC_E_108_CS` - the running-cost report with no limit, and the `LimitSet` event.
- `TC_B_03_CS` - the connector statuses step 5 counts, and the startup
  `SecurityEventNotification` its schema sweep validates.

### Three cases read "nothing happened" at an instant

`TC_B_21_CS`, `TC_B_101_CS` and `TC_B_104_CS` asserted an absence by reading a list the moment
a response arrived, so a station that ended the transaction, or resumed it, a moment later
passed. The absence is now read over a window. These were false passes rather than false
failures, which is the more expensive of the two.

### The suite fails when a case runs fewer assertions under load

A check that reads a list before the message it is about has arrived does not fail, it silently
does not run, and the run reports one assertion fewer and still a pass. `TC_B_03_CS` did exactly
that between two runs of the same commit: 9445 assertions at concurrency 8, 9444 at 16, both
green. `tests/test_assertion_names_under_load.py` now runs the cases in that class at
concurrency 8 and again at 16 and asserts each case ran the same assertion names both times.

### The fault matrix keeps the case's error string

A matrix row that said `status=error` with no failed check dropped the message that explained
it, which is why a one-off in `TC_B_107_CS` cannot be named from the record. The row now carries
the error and prints it on a miss.

### A fault that proves the schema sweep bites

`malformed_security_event_21` sends a `SecurityEventNotification` whose timestamp is not the
date-time the schema requires. `TC_B_03_CS` fails on
`tc_b_03_cs: SecurityEventNotificationRequest matches the 2.1 schema` and on nothing else, which
is how the wait above is proven to matter.

## Open item

`TC_B_107_CS` ended `status=error` with no failed check once, in the 2.1 block-B fault matrix row
for `network_priority_not_updated`. It has not been reproduced: six isolated runs with that fault,
three two-case combinations, the full 61-case block at concurrency 8, and the same row with the
machine loaded by eight CPU burners all fail on the declared check, in 0.1 s or less. To catch it
next time, run the block-B matrix row on a machine that has been busy for a while rather than a
fresh one, and read the row's new `error` field, which says which of the three error paths the
case took.

## Measured on this release

All on one commit, `73ed366`.

The tag carries two commits after that: one changes this file and nothing else, and one changes
the version string in `pyproject.toml` and `__init__.py` to 2.0.1 and nothing else. Every number
below was measured on `73ed366`, and the code those numbers describe is unchanged between it and
the tagged commit.

From CI on that commit: 2.0.1 230/230 in 59 s, Edition 4 422/422 in 82 s.

Locally on that commit: 2.1 580/580 with 9445/9445 assertions at `--concurrency 8`, and 580/580
with 9445/9445 again at `--concurrency 16`, every case running the same number of checks both
times; 1.6 107/107 with 1202/1202.

One thing a reader should know about the local numbers: the machine that produced them has one
core. Running the 2.0.1 suite there at `--concurrency 8` produced two isolated failures, on
different cases (`TC_C_18_CS`, `TC_B_51_CS`), each of which passes on its own and neither of
which reproduces; three runs of the same suite on the same commit at `--concurrency 2` were
230/230 every time, and CI does not reproduce either failure. So the 2.0.1 and Edition 4 claims
above are CI's, and the 2.1 and 1.6 numbers are from the single-core box.

Gate suite 101 tests, one skipped. Every fault belonging to a changed case fails on the check it
declares, 17 of 17. The 2.1 fault matrix caught 610 of 610 faults across all nineteen blocks, and
the 2.0.1 matrix 436 of 436 across blocks A to P; blocks Q, R and S hold no 2.0.1 fault, and the
matrix refuses to report 0 of 0 as a pass.

## Install

```bash
pip install ocppconform
pip install "ocppconform @ git+https://github.com/parijat1222q/ocppconform@v2.0.1"
```

The release page carries `ocppconform-2.0.1-py3-none-any.whl` and
`ocppconform-2.0.1.tar.gz`, with a `SHA256SUMS` beside them, if you would rather install a fixed
file than install from the tag.

`uses: parijat1222q/ocppconform@v1` moves to this release on its own.

