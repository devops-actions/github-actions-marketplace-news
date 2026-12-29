---
title: Tulgey free check
date: 2026-12-29 10:46:23 +00:00
tags:
  - crichards0070
  - GitHub Actions
draft: false
repo: https://github.com/crichards0070/tulgey-check
marketplace: https://github.com/marketplace/actions/tulgey-free-check
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `tulgey-check`, is designed to automate the detection and reporting of five common security mistakes in apps that handle payments. It helps developers find issues related to password storage, sensitive keys, price calculation, payment confirmation, and access control to databases by scanning code and configuration files. The action runs locally or on GitHub and provides real-time feedback for each detected mistake, allowing users to quickly identify and address potential vulnerabilities in their applications.
---


Version updated for **https://github.com/crichards0070/tulgey-check** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tulgey-free-check) to find the latest changes.

## Action Summary

This GitHub Action, `tulgey-check`, is designed to automate the detection and reporting of five common security mistakes in apps that handle payments. It helps developers find issues related to password storage, sensitive keys, price calculation, payment confirmation, and access control to databases by scanning code and configuration files. The action runs locally or on GitHub and provides real-time feedback for each detected mistake, allowing users to quickly identify and address potential vulnerabilities in their applications.

## What's Changed

Looks for five costly mistakes in apps that take payments, and explains each one in plain words:

- a settings file with passwords or keys in the project
- live Stripe, Amazon or GitHub keys, or a private key, written in a file
- a price that comes from the customer's browser
- a "paid" message that is trusted without checking who sent it
- a Supabase table with no rule for who may read it

It is free and sends nothing anywhere. It uses simple text matching, so it can miss things and it can be wrong. A clean result does not mean your app is safe.

Setup takes one small file. The steps are in the README. If the check is wrong about your project, please open an issue, without pasting real keys or passwords.

Sivil Consults LTD Co, info@sivilltd.com
1209 Mountain Road PL NE, #13347, Albuquerque, NM 87110, 402-870-6660
1020 Leavenworth Street, #330, Omaha, NE 68102, 531-207-4113

