---
title: Set up groovyfmt
date: 2026-12-30 00:57:08 +00:00
tags:
  - costajohnt
  - GitHub Actions
draft: false
repo: https://github.com/costajohnt/groovyfmt
marketplace: https://github.com/marketplace/actions/set-up-groovyfmt
version: v0.34.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action automates the formatting of Groovy, Gradle build scripts, and Jenkinsfiles using a static Rust binary. It supports all npm-groovy-lint rules and provides options to re-indent lines, trim whitespace, and collapse blank lines. The action is fast and safe, as it only changes whitespace by default and re-parses files before applying changes.
---


Version updated for **https://github.com/costajohnt/groovyfmt** to version **v0.34.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/set-up-groovyfmt) to find the latest changes.

## Action Summary

The GitHub Action automates the formatting of Groovy, Gradle build scripts, and Jenkinsfiles using a static Rust binary. It supports all npm-groovy-lint rules and provides options to re-indent lines, trim whitespace, and collapse blank lines. The action is fast and safe, as it only changes whitespace by default and re-parses files before applying changes.

## What's Changed

## What's Changed
* MegaLinter plugin: groovyfmt 0.33.0 by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/371
* Lint rules can have options, with CodeNarc's names by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/372
* Lint: no limit on the number of themed rules by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/374
* Lint: ten rules on names, with CodeNarc's options by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/373
* Lint rules on blank lines, trailing commas and tabs by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/375
* Lint rules on size, complexity and what a project rules out by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/376
* Lint rules on braces by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/377
* Lint: 15 rules on unnecessary words and statements by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/378
* Charge patterns for what they cost, and cut long names in messages by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/379
* Lint rules on types, conventions, imports and duplicate literals by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/380
* DeadCode takes linear time on nested code by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/382
* Lint: 22 rules on calls, casts and literals with a shorter form by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/381
* Read a project's .groovylintrc.json without conversion by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/383
* Fix a run of semicolons in one round by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/384
* Read a command call of names as one statement, and other valid code that parsed into the wrong tree by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/386
* Drop what lint rules did about trees that now read right by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/387
* Lint: 9 rules on conditions and strings with a simpler form by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/385
* Follow npm-groovy-lint's groovylint-disable comments by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/388
* Read the JSON lists of a .groovylintrc.json as option values by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/389
* Give rules the severity npm-groovy-lint shows for them by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/390
* UnusedVariable: the variable's own value and the names of other things are no uses by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/392
* Lint: suppressions in linear time by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/394
* Lint: x.equals(x), an import that an annotated one has, a statement after a label by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/393
* Lint: say that the layout rules of a .groovylintrc.json are the formatter's by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/395
* Lint: 30 rules on explicit calls and on code to avoid by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/391
* Lint: take .nf files where npm-groovy-lint's configuration is in use by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/397
* UnnecessaryToString: fix it on a string with $ by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/400
* Lint: else if chains in linear time by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/401
* Read a line that starts with + or - as a statement of its own by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/402
* Lint: 13 rules on how classes, closures and conditions are set out by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/398
* Test: the scaling harness's own tests count their work by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/403
* docs: document Nextflow typed-syntax limitation and .nf exclusion by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/404
* fix: keep the semicolon that is all the last label of a switch has by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/407
* Limit what all patterns and ruleset references of a config take by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/406
* Read patterns in options as Java does, or refuse them by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/409
* Fix false reports of default rules and a stack overflow on nested Spock blocks by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/410
* Suppressions cover what they do in CodeNarc, and groovyfmt-ignore its own line by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/412
* Lint in linear time on nested classes, operator methods and long comments; three small repairs by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/413
* Grammar: bound the scanner's look-ahead, and count a line's column once by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/414
* Lint: names before a superscript in a string, and three more from the second review by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/415
* Bound three things that untrusted input could make large by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/417
* fix: withhold the lint fixes that aren't certain by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/418
* Withhold more fixes that aren't certain by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/419
* Add 28 CodeNarc rules on classes, the JDK and collections by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/420
* Add 25 CodeNarc rules on Javadoc and Grails by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/422
* Add CodeNarc's 20 other rules on tests by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/421
* Read what a class or a declaration says once by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/424
* Report void methods that return a value, and close the gaps beside the rules by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/423
* Docs: compare with npm-groovy-lint on 27 projects by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/405
* Release 0.34.0 by @costajohnt in https://github.com/costajohnt/groovyfmt/pull/425


**Full Changelog**: https://github.com/costajohnt/groovyfmt/compare/v0.33.0...v0.34.0
