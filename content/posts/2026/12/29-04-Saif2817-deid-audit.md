---
title: deid-audit FHIR Privacy Regression Gate
date: 2026-12-29 04:15:31 +00:00
tags:
  - Saif2817
  - GitHub Actions
draft: false
repo: https://github.com/Saif2817/deid-audit
marketplace: https://github.com/marketplace/actions/deid-audit-fhir-privacy-regression-gate
version: v0.1.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The deid-audit GitHub Action automates the independent, offline-first auditing of paired source and de-identified FHIR R4 data using deterministic verification and structurally value-free reporting. It solves the problem of silently failing de-identification pipelines after upgrades or changes by checking structural and content rules separately from the engine that produced the data. The tool is compatible with Python 3.11, supports Linux, Windows, and macOS on Python 3.11–3.13, and is focused on FHIR R4 standards.
---


Version updated for **https://github.com/Saif2817/deid-audit** to version **v0.1.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/deid-audit-fhir-privacy-regression-gate) to find the latest changes.

## Action Summary

The deid-audit GitHub Action automates the independent, offline-first auditing of paired source and de-identified FHIR R4 data using deterministic verification and structurally value-free reporting. It solves the problem of silently failing de-identification pipelines after upgrades or changes by checking structural and content rules separately from the engine that produced the data. The tool is compatible with Python 3.11, supports Linux, Windows, and macOS on Python 3.11–3.13, and is focused on FHIR R4 standards.

## What's Changed

# deid-audit v0.1.2

### Fixed
- **Resource-context scoping for `CANARY-PARTIAL-001` (`canary.py`):**
  Scoped blocking `Address.city` differential canary checks (`CANARY-PARTIAL-001`)
  in `_match_node_variant` to person/identity resources (`Patient`,
  `RelatedPerson`, `Person`, `Practitioner`) and exempted profile-allowed
  facility business addresses (`Organization`, `Location`) from false-positive
  `city` findings when patients and facilities share a city. Added `Person` to
  `_IDENTITY_RESOURCE_TYPES` and `_DIRECT_ID_RESOURCE_TYPES` for consistent
  extraction and matching. Sensitive `Patient` tokens (full/partial names,
  SSNs, phone numbers, emails, street addresses, 5-digit postal codes) leaked
  into `Organization` fields continue to fail strictly.
- **`Bundle.entry` traversal for `HIPAA-PAT-001` (`policy.py`):**
  Updated `_inspect_resource` so the recursive pattern/structure scan skips
  only `Bundle.entry[].resource` dict payloads (which are already inspected
  recursively), rather than skipping all of `Bundle.entry`. `HIPAA-PAT-001` and
  `FHIR-EXT-001` now inspect `Bundle.entry.fullUrl`, `request.url`,
  `response.location`, `link.url`, and entry extensions without double-counting
  child resources. (`deid-audit demo` now emits 10 blocking findings, adding
  `HIPAA-PAT-001` on `Bundle.entry[0].fullUrl`.)

