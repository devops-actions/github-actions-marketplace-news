---
title: Exposure Audit
date: 2027-01-01 01:47:30 +00:00
tags:
  - vikashagarwal
  - GitHub Actions
draft: false
repo: https://github.com/vikashagarwal/exposure_audit
marketplace: https://github.com/marketplace/actions/exposure-audit
version: v0.9.2
dependentsNumber: "?"
actionType: Docker
actionSummary: |
  The GitHub Action "exposure_audit" is designed to analyze your application's security posture by identifying open vulnerabilities in installed packages, JavaScript libraries, Ruby and Node.js versions, and more. It helps determine which vulnerabilities are already being exploited (CISA KEV, EPSS) and flags malicious packages. The action also monitors for new gems whose names resemble well-known gem names and suggests the best course of action to fix vulnerabilities before installing updates.
---


Version updated for **https://github.com/vikashagarwal/exposure_audit** to version **v0.9.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/exposure-audit) to find the latest changes.

## Action Summary

The GitHub Action "exposure_audit" is designed to analyze your application's security posture by identifying open vulnerabilities in installed packages, JavaScript libraries, Ruby and Node.js versions, and more. It helps determine which vulnerabilities are already being exploited (CISA KEV, EPSS) and flags malicious packages. The action also monitors for new gems whose names resemble well-known gem names and suggests the best course of action to fix vulnerabilities before installing updates.

## What's Changed

Why 0.9.2: fixes only, nothing new to learn or set. A scan that stopped on a file in another encoding now finishes, and can list findings it never got to. A GitHub Actions finding on a commit that is already the fix is gone. 5 of 102 "the app's own code uses it" findings on 50 public Rails apps go from "Really exposed" to "Probably exposed", so the counts, the badge and the VEX can change a little.

Fixed:

- **"The app's own code uses it": two more causes of wrong matches.** Of the 102 such findings of 0.9.1 on 50 public Rails apps, 97 are left; the 5 that are gone were all wrong, and they are "Probably exposed" now. In detail:
  - An advisory about one of Devise's modules (CVE-2026-32700 is about `:confirmable`) counts only when the app turns that module on. The views that Devise generates name `unconfirmed_email` in every app. The report now says "about Devise's `:confirmable`, which the app's own code does not turn on".
  - A list under "Not affected in ...:", "`axios.create()` remains unaffected" and "Applications that always use `axios.create()` are not affected" are read for what they say: `axios.create` is not the vulnerable part of CVE-2026-101902.
- **A file that is not valid UTF-8 no longer stops the scan.** One Latin-1 character in a `Gemfile`, `Dockerfile`, `.ruby-version` or compose file, or a copied JavaScript library with such bytes, ended it with "invalid byte sequence in UTF-8". A lockfile or workflow with one was reported as unreadable, and an updated gem with one was not reviewed. In a folder that is not a git repository, a view or script with one was left out of every search without a word, so a library that only it loads was missed. All are read now. A file whose *name* is not valid UTF-8 stopped the scan too; it is now left out and the rest is scanned.
- **GitHub Actions pinned to a commit: a wrong finding when the comment beside it is out of date.** `pypa/gh-action-pypi-publish@7245906... # v1.14.0` is the commit of 1.14.3, the fixed release. A commit that the advisory names as its fix is not reported any more, whatever the comment says; 11 of the 65 advisories in OSV.dev's list name one. The other findings on a commit now say that the version comes from the comment and that the commit was not looked up.
- **"Fixed in" lists versions only.** Some advisories also name the commit that fixes them, and one whose id starts with a digit was shown as if it were a version.
- **Corrected numbers for 0.9.0 and 0.9.1.** All 126 findings of 0.9.0 were checked a second time, for what each flaw needs. 93 were right and 33 wrong, not 98 and 28. In 0.9.1, 7 of 102 were wrong, not 3; with the two fixes above, 2 of 97. Both checks were done by an AI assistant that read the advisories and the apps' source; "by hand" in the entries below means that. The gem itself uses no AI.

Run time: one more search, only when an open Devise advisory is about a module: less than a second on the largest of the 50 apps. The other fixes: no measurable difference.

Upgrade: `gem update exposure_audit`; `~> 0.9.0` in the Gemfile takes it with `bundle update exposure_audit`. GitHub Action: `vikashagarwal/exposure_audit@v0.9.2`.


