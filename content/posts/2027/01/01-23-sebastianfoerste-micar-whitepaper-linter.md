---
title: "MiCAR Whitepaper Lint"
date: 2027-01-01 23:05:33 +00:00
tags:
  - "sebastianfoerste"
  - GitHub Actions
draft: false
repo: "https://github.com/sebastianfoerste/micar-whitepaper-linter"
marketplace: "https://github.com/marketplace/actions/micar-whitepaper-lint"
version: "v1.5.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "This GitHub Action is a Python-based linter designed to check the completeness and quality of draft MiCAR white papers. It ensures that required sections such as 'summary' and 'risk_warning' are present, provides guidance on missing elements, and identifies inconsistencies with legal requirements. The action can run as a CLI tool or through a GitHub Actions workflow for automated checks."
---


Version updated for **https://github.com/sebastianfoerste/micar-whitepaper-linter** to version **v1.5.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/micar-whitepaper-lint) to find the latest changes.

## Action Summary

This GitHub Action is a Python-based linter designed to check the completeness and quality of draft MiCAR white papers. It ensures that required sections such as 'summary' and 'risk_warning' are present, provides guidance on missing elements, and identifies inconsistencies with legal requirements. The action can run as a CLI tool or through a GitHub Actions workflow for automated checks.

## What's Changed

`v1.5.0` marks both the PyPI package (`1.5.0`) and the GitHub Action, and `v1` points here (`fb07a2e`).

Release date: 31 December 2026.


```yaml
- uses: sebastianfoerste/micar-whitepaper-linter@v1
  with:
    whitepaper: drafts/whitepaper.json
```

```bash
pip install "micar-whitepaper-linter[docx]==1.5.0"
```

## Added and Changed

- **Sub-headings and unanswered fields**: a field whose sub-headings say only "N/A", "Unknown", "No information could be identified ..." or placeholders is now read as that mark alone. "Could not be found", "Could not be determined" and the like ("Konnte nicht ermittelt werden") read as "Unknown" does. Where one part holds an answer, the whole field stays an answer; no finding names the open part.
- **Severity threshold**: `micar-lint --fail-on blocker|major|minor` exits 1 when a finding of that severity or above is open, its status being review or missing. `--strict` is the same as `--fail-on blocker` and keeps its exit codes.
- **PDF drafts**: the sections of a PDF drawn up on the template of Implementing Regulation (EU) 2024/2984 are read by the field numbers it prints. The white-paper type is taken from `--type`, then the type declared in the template's type field, then, for a PDF, the regime of the template table, and finally the wording.
- **iXBRL**: `COMMON.IXBRL_TAGGING` adds native offline checks against the ESMA MiCA Taxonomy 2025 and the ESMA MiCA Reporting Manual v1.0.
- **New and extended rules**: `ANNEX_I.FUTURE_VALUE` and `ANNEX_II.FUTURE_VALUE` flag assertions on the future value of a crypto-asset. `COMMON.SUMMARY` checks the predefined warning and, for `art` and `emt`, the right of redemption. New consistency rules compare fields and tags in numbered-field XHTML.
- **Comparisons and portfolios**: `--previous <path>` with `--modification-output <path>` compares a modified white paper with the version it modifies; `--parity-output <path>` compares language versions; `--portfolio-output <path>` compares numbered-field files in a directory run.
- **Further document checks**: `micar-lint FILE --explanation [--whitepaper WP]` checks the explanation under Art. 8(4) MiCAR. `micar-lint <bundle> --verify-bundle` verifies a review bundle against its manifest.
- **Q&A and starters**: reports link rules and documents to ESMA and EBA Q&As. The starter template has one starter per token type.
- **Python**: CI runs `make check` on Python 3.15 as well; the minimum stays Python 3.13.
- **Action pins**: `astral-sh/setup-uv` pinned to v10.4.2 (`36300bab3f61b84e19f32b6bd26b7897f3c7e951`) and `github/codeql-action/upload-sarif` pinned to v4.39.7 (`536ab0cf61cdc964bbc218ac93b5274e7c297b2c`).
- **Security**: the minimum pypdf version rises from 4.0 to 6.21.4.

## Upgrading

- Expect different results on the same draft. 1.4.0 and this version were run locally, each with the regime of the register entry, on 429 white papers from ESMA's interim register (nothing committed). The median number of open blockers per paper rises from 6 to 19 on 184 numbered-field XHTML papers (more in 153 papers, fewer in 2) and falls from 11 to 5 on 245 PDFs (fewer in 239, more in 2). The counts are machine flags, not verdicts on those papers, and the two groups do not compare with each other: the point rules and the field-only template rules do not run on a PDF.
- On numbered-field XHTML most new blockers come from the point rules, which read an answer such as "Not applicable, as ..." as "N/A" and send it to Review (see Fixed). Papers that seek admission to trading only are affected most, in Part E. "Unknown" and "No information could be identified ..." go to Review as well.
- `COMMON.MANAGEMENT_STATEMENT` asks for a term on omissions (see Changed), `COMMON.SUMMARY` for the predefined warning and, for `art` and `emt`, the right of redemption (see Fixed), in every input format. `RTS.SUSTAINABILITY_INDICATORS` also checks the optional indicators and asks for the source of an indicator given voluntarily (see Added). All three are BLOCKERs. A German summary that writes the predefined warning with ae, oe, ue and ss passed `COMMON.SUMMARY` in 1.4.0 and now goes to Review: only listed terms match that spelling, not the predefined wording.
- `--strict`, which the Action sets by default, still exits 1 on every white paper without a sign-off file, because `COMMON.IXBRL_TAGGING` never passes. With a sign-off file the exit code can change in both directions: on 44 of the 245 PDFs that gate is now the only open blocker, on none with 1.4.0, while an ART draft whose two never-pass gates are acknowledged can now fail on `COMMON.SUMMARY`.
- A sign-off file written for 1.4.0 still applies to the same file version, and its entry for `COMMON.IXBRL_TAGGING` then also covers the taxonomy and Reporting Manual defects that the gate reports only from this version on. `--strict` and `--fail-on` do not count them, so read the finding again before relying on an earlier sign-off.
- Without `--type`, a document takes the type it declares in the type field of the template, then, for a PDF, the regime of the template table it prints, and only then the regime its wording suggests; 1.4.0 read the wording alone. A JSON draft keeps its own `type`. A numbered-field XHTML draft that declares its type no longer stops without `--type`, but only the bare code (`OTHR`, `ARTW` or `EMTW`) counts: 50 of the 184 papers give it so, and the other 134 still need `--type`.
- pypdf 6.21.4 or later is required (1.4.0: 4.0). Installing the package upgrades an older pypdf in the same environment.
- The `--json` report has new keys: `document_qa_references` and, for a white paper, `rule_language` at the top level, and `qa_references` in every finding. No key is removed or renamed.
- Abbreviated flags: argparse accepts a flag shortened to a prefix that only one option starts with. In `micar-lint` (also run as `micar-whitepaper-linter` or `python -m micar_linter`), `--v`, `--ve` and `--ver`, which 1.4.0 took as `--version`, now also match `--verify-bundle` and exit 2. Write the flags in full. The other commands take the same abbreviations as in 1.4.0.
- The Action's inputs and outputs are unchanged. `--fail-on`, `--explanation` and `--portfolio-output` can be passed through `extra-args`. `--parity-output`, `--modification-output` and `--verify-bundle` cannot: they refuse the CI outputs that the Action always writes and exit 2.

Full list of changes: [CHANGELOG.md](https://github.com/sebastianfoerste/micar-whitepaper-linter/blob/main/CHANGELOG.md#150---2026-12-31)

Not legal advice. The linter flags candidate disclosure gaps for a lawyer to review.

