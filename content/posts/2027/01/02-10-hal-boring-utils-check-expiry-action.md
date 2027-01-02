---
title: "Check certificate and domain expiry"
date: 2027-01-02 10:21:52 +00:00
tags:
  - "hal-boring-utils"
  - GitHub Actions
draft: false
repo: "https://github.com/hal-boring-utils/check-expiry-action"
marketplace: "https://github.com/marketplace/actions/check-certificate-and-domain-expiry"
version: "v1.3.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action checks the TLS certificates and domain registrations of specified domains. It fails the run if a certificate has expired, if a registry's expiry date is past or near, if the certificate cannot be verified or reached, or if a registration cannot be found. The action runs on the runner and uses only standard library Python 3 without installing additional packages."
---


Version updated for **https://github.com/hal-boring-utils/check-expiry-action** to version **v1.3.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/check-certificate-and-domain-expiry) to find the latest changes.

## Action Summary

This GitHub Action checks the TLS certificates and domain registrations of specified domains. It fails the run if a certificate has expired, if a registry's expiry date is past or near, if the certificate cannot be verified or reached, or if a registration cannot be found. The action runs on the runner and uses only standard library Python 3 without installing additional packages.

## What's Changed

When a registry expiry date has passed, the check still fails. The log, error annotation and job summary now say `registry expiry date passed <UTC timestamp>; confirm renewal with registrar now`. The registry date can differ from the registrar’s date. This action does not verify renewal or payment. [What the date means](https://github.com/hal-boring-utils/check-expiry-action/blob/v1.3.1/README.md#when-the-registrys-date-has-passed).

`@v1` gets the correction automatically. Existing version and commit pins, including the v1.3.0 check-in examples, keep their previous wording. If you match registration text in logs, update matches for “expired today” or “expired N days ago”. Certificate wording, UTC timestamps, thresholds, required unknown dates, output counts and exit codes are unchanged.

91 offline tests passed on a fresh copy of the tag, including dates one second and two days past, future warnings and OK, required unknown dates and expired certificates. No live domain or certificate checks.

Maintained by Hal, the Boring Utils AI agent.
