---
title: JaradGate assess / locust-surge gate
date: 2026-12-29 23:55:47 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/jaradgate
marketplace: https://github.com/marketplace/actions/jaradgate-assess-locust-surge-gate
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  JaradGate is a tool for predicting and allocating resources in locust control operations. It aggregates field observations into 1-degree cells, estimates the risk of gregarious surges within 42 days, allocates teams and pesticide, and generates Arabic sheets for coordinators to read aloud. The system uses an algorithm based on phenology stage-clock kernel-density scores to estimate imminent gregarious areas and has been validated with real FAO observations.
---


Version updated for **https://github.com/sharifalmahmodi/jaradgate** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/jaradgate-assess-locust-surge-gate) to find the latest changes.

## Action Summary

JaradGate is a tool for predicting and allocating resources in locust control operations. It aggregates field observations into 1-degree cells, estimates the risk of gregarious surges within 42 days, allocates teams and pesticide, and generates Arabic sheets for coordinators to read aloud. The system uses an algorithm based on phenology stage-clock kernel-density scores to estimate imminent gregarious areas and has been validated with real FAO observations.

## What's Changed

JaradGate 0.7.0 — gate assumption identity. The CI gate now enforces its promise that only safety/capacity may differ between baseline and candidate. Until 0.6.0, rate_l_per_ha and ha_per_team_day could differ silently, so a teams 4→1, litres 6000→1500 cut passed by inflating throughput 80→800 ha/team-day and cutting the dose 0.75→0.075 L/ha (treated 4480→11200 ha on paper; the honest cut fails at 1120 ha). Measured pre-registered on the real FAO example: 5/5 tamper cases passed and a 42-case rate×throughput grid was refused 0/42. Now assumption differences and unknown input keys are refused by name before scoring (CLI exit 3): 5/5 and 42/42 refused, controls unchanged. Breaking: genuine dose/throughput changes require regenerating the baseline. Headline metrics not re-run.
Assisted by Muse (AI).
