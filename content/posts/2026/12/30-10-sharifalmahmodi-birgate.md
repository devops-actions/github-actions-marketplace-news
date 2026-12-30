---
title: BirGate assess / well-drying gate
date: 2026-12-30 10:44:48 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/birgate
marketplace: https://github.com/marketplace/actions/birgate-assess-well-drying-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  BirGate is an offline tool designed to automate the process of assessing well health, estimating water table crossing probabilities, allocating scarce resources, and printing well sheets for water authorities. It solves problems related to real-time monitoring of well data, decision-making under uncertainty, and efficient allocation of limited resources in arid areas. The action provides a method to estimate critical depth probabilities within 180 days and allocate crew-days efficiently based on this estimation, offering insights into the safety odds-inflation factor.
---


Version updated for **https://github.com/sharifalmahmodi/birgate** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/birgate-assess-well-drying-gate) to find the latest changes.

## Action Summary

BirGate is an offline tool designed to automate the process of assessing well health, estimating water table crossing probabilities, allocating scarce resources, and printing well sheets for water authorities. It solves problems related to real-time monitoring of well data, decision-making under uncertainty, and efficient allocation of limited resources in arid areas. The action provides a method to estimate critical depth probabilities within 180 days and allocate crew-days efficiently based on this estimation, offering insights into the safety odds-inflation factor.

## What's Changed

## BirGate v0.8.0 — gate contract

- Gate parameters are now validated by name before scoring.
- A full disarm using NaN/inf values or a truthy string is now refused.
- The horizon is compared at its effective value.
- Test suite expanded to 35 tests.
