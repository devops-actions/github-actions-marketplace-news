---
title: Snoutfox requirements traceability
date: 2026-12-30 17:30:38 +00:00
tags:
  - Oktafku
  - GitHub Actions
draft: false
repo: https://github.com/Oktafku/snoutfox
marketplace: https://github.com/marketplace/actions/snoutfox-requirements-traceability
version: v1.1.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Snoutfox is an open-source tool that automates the process of finding requirements in tests. It links test results to their corresponding requirements, evaluates them by risk, and generates a dated report on gaps between tested and untested requirements. The tool solves the problem of ensuring all requirements are covered by tests and ranks risks for prioritizing improvements.
---


Version updated for **https://github.com/Oktafku/snoutfox** to version **v1.1.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/snoutfox-requirements-traceability) to find the latest changes.

## Action Summary

Snoutfox is an open-source tool that automates the process of finding requirements in tests. It links test results to their corresponding requirements, evaluates them by risk, and generates a dated report on gaps between tested and untested requirements. The tool solves the problem of ensuring all requirements are covered by tests and ranks risks for prioritizing improvements.

## What's Changed

Security update: yes, moderate severity. The Action could upload files from other places on the build machine: it looked for the new report in the report folder, and a pull request can bring files and links there. So it could take a folder of the pull request for a part of the report and upload what the links in it lead to, and everyone who can read the repository could download that. This matters if the job checks pull requests from people you don't trust and doesn't run their code anyway. Now the Action uploads only the report that Snoutfox says it wrote, and nothing after an error. The command line tool alone is not affected.

## New

- **`snoutfox scan reports/`** needs no requirements file. It reads the JUnit files in a folder and lists tests that look fine there although they did not run, broke off, had a failed check inside or are known to fail. [What it says](https://github.com/Oktafku/snoutfox/blob/main/docs/formats.md#results-without-requirements-snoutfox-scan)
- **`snoutfox recheck evidence-1.4.json archive/`** says whether a report still fits the input files in that folder and whether they give the same verdicts. So keep the input files with the report. [What that shows, and what it can't](https://github.com/Oktafku/snoutfox/blob/main/docs/formats.md#check-a-report-again-snoutfox-recheck)
- **One more page with `--pack cra`:** `evidence-<release>.cra.html` has the tests, results and gaps for each point of Annex I of the Cyber Resilience Act, and the points that no requirement names. It doesn't say that a point is met. [What is on it](https://github.com/Oktafku/snoutfox/blob/main/docs/formats.md#tests-by-point-of-cra-annex-i)

The Action uploads the new page with the report. If a test counts as failed only because of a word in its `status` or `result`, the report now quotes that word.

The file formats stay the same, and the same input gives the same verdicts as in 1.0.0.

**Known limits:** some tools write a test that checked nothing exactly like a pass, so an empty list from `scan` doesn't mean that every test checked something. The cases we know are [listed](https://github.com/Oktafku/snoutfox/blob/main/docs/formats.md#passed-failed-not-run). `recheck` shows that a report and its files fit together, not who wrote them: the report has no signature.

To update: `pip install --upgrade snoutfox`, or `uses: Oktafku/snoutfox@v1.1.0` for the Action.

Clause mappings are informative, not legal advice. A report is not a conformity assessment and not a certificate. A person has to read it and decide.
