---
title: "lemma-gate"
date: 2027-01-02 10:14:40 +00:00
tags:
  - "lemma-silicon"
  - GitHub Actions
draft: false
repo: "https://github.com/lemma-silicon/lemma-gate"
marketplace: "https://github.com/marketplace/actions/lemma-gate"
version: "v1.1.1"
dependentsNumber: "?"
actionType: "Docker"
actionSummary: "The `lemma-gate` GitHub Action automates the grading of SystemVerilog assertions by proving them on RTL designs. It helps detect bugs in assertions without requiring a language model or API key. The tool provides an executive triage report, full report with waveform for each escaped fault, attestation record, and SARIF/JUnit files for code hosts and CI servers. It supports parallel execution and measures execution times, making it suitable for both reference projects and user-designed RTL and assertions."
---


Version updated for **https://github.com/lemma-silicon/lemma-gate** to version **v1.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lemma-gate) to find the latest changes.

## Action Summary

The `lemma-gate` GitHub Action automates the grading of SystemVerilog assertions by proving them on RTL designs. It helps detect bugs in assertions without requiring a language model or API key. The tool provides an executive triage report, full report with waveform for each escaped fault, attestation record, and SARIF/JUnit files for code hosts and CI servers. It supports parallel execution and measures execution times, making it suitable for both reference projects and user-designed RTL and assertions.

## What's Changed

Each record now names its two-state boundary, and the offline appliance is signed. No engine, method, class or threshold changed.

```sh
pip install git+https://github.com/lemma-silicon/lemma-gate@v1.1.1
lemma-gate mirror rtl/ --sva sva/ --top my_block --out-dir grade/
```

## What is new

- **Two-state semantics by name.** Each record of LVEF 2.0 says `"semantic_model": "two_state_formal_only"`, and so do `REPORT.md`, `report.html` and the signed predicate. Every signal is 0 or 1. X and Z are out of scope and fail-closed: an assertion with `$isunknown`, `$countbits` or a Z literal is refused and never counted as passed, and an X stands for an arbitrary 0 or 1. The gate did this before too. Now the record says it, and tests hold the gate to it. [Chapter 3 of LVEF 2.0](https://github.com/lemma-silicon/lemma-gate/blob/v1.1.1/docs/LVEF_v2_0.md#3-the-record) has the details. X-propagation needs a four-state simulator.
- **A signed appliance.** The packed x64 image and `APPLIANCE_MANIFEST.json` are files of this release. One CI job packs the image, runs its whole offline life without a network, and signs that same file. An arm64 image, or one that you pack yourself, has no signature of ours.
- **Protected `main`.** A change needs a pull request on which `unit`, `eda`, `action` and `offline-lifecycle` pass. Force pushes and deletion are blocked, for administrators too. There is one maintainer, so no second person has to approve.

The digest of a record made with 1.1.1 differs from that of 1.1.0, because the version and the new field are in it. `lemma-gate compare` accepts a record of 1.1.0 as a baseline. The sealed benchmark records still name 1.0.0, and the CI of this commit graded all four blocks again with the same result. The speed and memory figures in the [notes of v1.1.0](https://github.com/lemma-silicon/lemma-gate/releases/tag/v1.1.0) were not measured again.

## Check the signatures

The [CI run of this commit](https://github.com/lemma-silicon/lemma-gate/actions/runs/52748847797) made the files of this release:

```sh
gh release download v1.1.1 --repo lemma-silicon/lemma-gate --dir v1.1.1
for f in v1.1.1/*.attestation.json v1.1.1/*.tar.gz v1.1.1/*.whl v1.1.1/sbom.cdx.json v1.1.1/APPLIANCE_MANIFEST.json; do
  gh attestation verify "$f" --repo lemma-silicon/lemma-gate
done
```

The files without a signature of their own are the offline validation record, the `.sha256` beside the archive, and the `*.lvef_predicate.json` files, whose content is in a signed statement.

A signature shows which workflow made a file, and from which commit. It does not make a result better, and it certifies no design.

All 42 jobs of that run are green. On x64 Linux 1,839 tests pass and 15 are skipped.

```yaml
- uses: lemma-silicon/lemma-gate@v1.1.1   # or @v1, which follows the 1.x releases
  with: {config: lemma.yaml, mode: advisory}
```

