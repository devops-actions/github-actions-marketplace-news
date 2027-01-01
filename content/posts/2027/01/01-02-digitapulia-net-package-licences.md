---
title: .NET package licences
date: 2027-01-01 02:21:44 +00:00
tags:
  - digitapulia
  - GitHub Actions
draft: false
repo: https://github.com/digitapulia/net-package-licences
marketplace: https://github.com/marketplace/actions/net-package-licences
version: v1.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks the licences of NuGet packages in a .NET project, ensuring that updating to newer versions does not change the licence. It compares the licenses of the current and new versions of each package and sends this information to digitapulia.tech for tracking purposes. The action also provides outputs indicating which packages would change license if updated.
---


Version updated for **https://github.com/digitapulia/net-package-licences** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/net-package-licences) to find the latest changes.

## Action Summary

This GitHub Action checks the licences of NuGet packages in a .NET project, ensuring that updating to newer versions does not change the licence. It compares the licenses of the current and new versions of each package and sends this information to digitapulia.tech for tracking purposes. The action also provides outputs indicating which packages would change license if updated.

## What's Changed

The job summary now lists the packages whose licences could not be compared, for example because the licence is only a link, and asks you to read them on nuget.org. It says "No newer version changes licence." only when every package was compared. The README states that up to 200 packages are followed in your account.
