---
title: Business calendars
date: 2027-01-01 17:30:50 +00:00
tags:
  - fizz
  - GitHub Actions
draft: false
repo: https://github.com/fizz/business-calendars
marketplace: https://github.com/marketplace/actions/business-calendars
version: v2.1.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `business-calendars` GitHub Action determines whether a given date is a business day in various countries, taking into account weekends, holidays, and make-up workdays. It can check specific days, entire countries, or groups of countries, and provides the appropriate response based on the input provided. The action also supports listing all countries and their codes for easy reference.
---


Version updated for **https://github.com/fizz/business-calendars** to version **v2.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/business-calendars) to find the latest changes.

## Action Summary

The `business-calendars` GitHub Action determines whether a given date is a business day in various countries, taking into account weekends, holidays, and make-up workdays. It can check specific days, entire countries, or groups of countries, and provides the appropriate response based on the input provided. The action also supports listing all countries and their codes for easy reference.

## What's Changed

`uvx business-calendars 2027-01-01 any` now prints only its answers. In 2.1.0 it also printed eight warnings, one for each country with an unconfirmed 2027.

A country gets no warning when the day is a holiday there. When a warning applies, one line names all the countries:

```console
business-calendars: az, hu, kg, kz, lv, mm, uz, vn: 2027 is unconfirmed, so make-up workdays can be missing
```

If uvx has an older version in its cache, run `uvx --refresh business-calendars list` one time.

