---
title: NthLayer Reliability Check
date: 2026-12-08 14:45:01 +00:00
tags:
  - rsionnach
  - GitHub Actions
draft: false
repo: https://github.com/rsionnach/nthlayer
marketplace: https://github.com/marketplace/actions/nthlayer-reliability-check
version: meta-v2.0.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  NthLayer is a tool that automates the monitoring and reporting of decision-making processes in production systems. It helps identify how often decisions are right by tracking their reversal rates, high-confidence failure rates, calibration, and other metrics. The action facilitates the recording and measurement of these decisions, providing insights into the reliability and accuracy of automated systems.
---


Version updated for **https://github.com/rsionnach/nthlayer** to version **meta-v2.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nthlayer-reliability-check) to find the latest changes.

## Action Summary

NthLayer is a tool that automates the monitoring and reporting of decision-making processes in production systems. It helps identify how often decisions are right by tracking their reversal rates, high-confidence failure rates, calibration, and other metrics. The action facilitates the recording and measurement of these decisions, providing insights into the reliability and accuracy of automated systems.

## What's Changed

## [2.0.0](https://github.com/rsionnach/nthlayer/compare/meta-v1.0.3...meta-v2.0.0) (2026-12-08)


### ⚠ BREAKING CHANGES

* pip install nthlayer now installs nthlayer-workers 5, whose measure module sends quality_breach and autonomy_change verdicts in the canonical Verdict.to_dict shape: values move from data.<key> to metadata.custom.<key>, the summary to subject.summary. Anyone reading these verdicts from core by data.<key> must read the new places; see meta-package/README.md and nthlayer-workers' docs/upgrading-5.0.md.
* pip install nthlayer now installs nthlayer-generate 5, whose AI-gate recording rules read the A1 section 4.5 nthlayer_* series with no fallback to ai_gate_*. Operators must export the new names; see meta-package/README.md and nthlayer-generate's "Upgrading to 5.0.0".

### Features

* meta-package installs nthlayer-generate 5.x (opensrm-omij) ([fc43b3a](https://github.com/rsionnach/nthlayer/commit/fc43b3ab50b926b34fd7608d44cd80853a0bc259))
* meta-package installs nthlayer-workers 5.x (opensrm-jz03) ([59786fe](https://github.com/rsionnach/nthlayer/commit/59786fe00f5243927f4fb321e096baa69a822a21))


### Documentation

* align CLAUDE.md and meta-package README with the new pitch ([bcf3dcf](https://github.com/rsionnach/nthlayer/commit/bcf3dcfd8a9500bd365a372b9870436278520b67))
* align CLAUDE.md and meta-package README with the new pitch ([28c916c](https://github.com/rsionnach/nthlayer/commit/28c916c343e844a0583a231ca5b47c20f1abe78c))
* name the RANGE check beside the other failures · opensrm-jz03 ([b104574](https://github.com/rsionnach/nthlayer/commit/b1045744f0836ce879a170ec037873cfca835d17))
