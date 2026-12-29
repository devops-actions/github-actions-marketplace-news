---
title: YORIAI effective judges
date: 2026-12-29 11:44:17 +00:00
tags:
  - ogasurfproject-jpg
  - GitHub Actions
draft: false
repo: https://github.com/ogasurfproject-jpg/yoriai
marketplace: https://github.com/marketplace/actions/yoriai-effective-judges
version: v0.16.21
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action measures the independence of an AI panel by comparing their answers with hypothetical votes that would be independent if they were unrelated. It calculates how many unique judgements the panel holds, providing a measure of AI model consistency and independence.
---


Version updated for **https://github.com/ogasurfproject-jpg/yoriai** to version **v0.16.21**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/yoriai-effective-judges) to find the latest changes.

## Action Summary

This GitHub Action measures the independence of an AI panel by comparing their answers with hypothetical votes that would be independent if they were unrelated. It calculates how many unique judgements the panel holds, providing a measure of AI model consistency and independence.

## What's Changed

The packages and the Action at 0.16.21: `npm install yoriai@0.16.21` (npm, with provenance) and `pip install yoriai==0.16.21` (PyPI, with attestations), both published from this repository's workflows, and `uses: ogasurfproject-jpg/yoriai@v0.16.21`.

**A second kind of locked machine**

`npx yoriai chain` follows one number, 2.067, from the public log and Bitcoin down to single steps of a calculation. One of its links says which program gave the 240 answers behind the number. Until now that rested on Google's word or on Intel's, and both services look at the same kind of machine: a processor of Intel's in a data center of Google's.

The four judges behind the number (Ministral 3 3B, Granite 4.2 3B, Qwen3 4B, Gemma 4 E2B) have now answered the same 180 questions in confidential containers of Microsoft Azure, on processors of AMD's. No company signs a token there. The processor signs its own report over the keys of the boot, the hash of the model's file and a Bitcoin block, and the checkers follow it to AMD's root certificate. All 720 answers are the ones given under Google's word and under Intel's, in the text, in the tokens, and in every bit of the numbers the words were chosen from.

- `npx yoriai chain` compares the answers under all three words (about 30 MB to fetch, no model, nothing is sent).
- The plan was public before the runs, and is inside the image: [`enclave/JUDGE_PLAN_7.md`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/enclave/JUDGE_PLAN_7.md). The records: [`records/attested-judge-6/`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/records/attested-judge-6).

**Checking an AMD report, in both packages**

`js/yoriai_snp.js` and `python/yoriai_snp.py` check the report of a confidential container of Azure without another package and without a network: AMD's certificates up to its root, the processor's signature, the rules the container was started under, and Microsoft's signed statement about the small virtual machine that enforces them. The format and what it rests on are in [`WITNESS.md`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/WITNESS.md), section 16. The 51 test vectors hold public reports of three generations of AMD's processors and the full set of a real container of 2023, and both implementations give the same reasons in the same order.

**What is still trusted**

For the new records alone: AMD's processor and firmware, Microsoft's statement, the publishers for what went into the models' files, and what Microsoft signs as part of its platform. The plan had a stricter set of rules that lets in nothing but the judge. Two regions of Azure refused to start a container under it, so the four ran under the plan's second set. With all three records, that they do not all fail at once. The number is about independence, not about being right.

No file that computes a number changed, and `VERSION` stays 0.16.0.

