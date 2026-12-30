---
title: YORIAI effective judges
date: 2026-12-30 09:53:26 +00:00
tags:
  - ogasurfproject-jpg
  - GitHub Actions
draft: false
repo: https://github.com/ogasurfproject-jpg/yoriai
marketplace: https://github.com/marketplace/actions/yoriai-effective-judges
version: v0.16.25
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  YORIAI measures the independence of AI panels by comparing their voting patterns with hypothetical scenarios where each voter's choices are unrelated. It helps identify if the panel’s agreement is meaningful or if it reflects shared biases or assumptions among the models. The action can be used to measure panels from various sources, including promptfoo, Inspect AI, and OpenTelemetry logs, and provides a quick way to understand how well a group of judges agree on questions.
---


Version updated for **https://github.com/ogasurfproject-jpg/yoriai** to version **v0.16.25**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/yoriai-effective-judges) to find the latest changes.

## Action Summary

YORIAI measures the independence of AI panels by comparing their voting patterns with hypothetical scenarios where each voter's choices are unrelated. It helps identify if the panel’s agreement is meaningful or if it reflects shared biases or assumptions among the models. The action can be used to measure panels from various sources, including promptfoo, Inspect AI, and OpenTelemetry logs, and provides a quick way to understand how well a group of judges agree on questions.

## What's Changed

The packages and the Action at 0.16.25: `npm install yoriai@0.16.25` (npm, with provenance) and `pip install yoriai==0.16.25` (PyPI, with attestations), both published from this repository's workflows, and `uses: ogasurfproject-jpg/yoriai@v0.16.25`.

**A dispute that both sides can decide alone**

Two sides who do not trust each other write down beforehand what was agreed, which question is asked if they fall out, which AI judges answer it, and what follows from each answer. If there is a dispute, each side works out the ruling on its own computer, and both get the same file, byte for byte. There is nobody in the middle.

```
npx yoriai clause --new > clause.json                a clause to start from
npx yoriai clause read clause.json                   what follows from each answer, the judges, and 64 digits for the contract
npx yoriai clause clause.json statements.json        ask the judges, once with each side heard first
```

The Python package works out the same ruling from the same record with a program of its own (`yoriai clause`), and 148 vectors hold both programs to the same bytes, so that a third one can be written: [`vectors/clause-v1.json`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/vectors/clause-v1.json).

It is not a court, and it does not find out what happened: the judges read what the two sides say. [`CLAUSE.md`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/CLAUSE.md) says what it does and what it does not.

**The council in a GitHub workflow**

```yaml
- uses: ogasurfproject-jpg/yoriai/council@v0.16.25
  with:
    question: Was the rule kept?
    options: |
      kept: The rule was kept, to the letter.
      broken: The rule was broken.
    items-file: item.txt
    pass-when: kept
```

Four open models from four makers answer on the machine of the job. No key, no account, nothing is sent anywhere. In [our own trial](https://github.com/ogasurfproject-jpg/yoriai/actions/runs/52664082993) a second machine, with another kind of processor, came to the same record. The other side of the pull request counts again on a laptop with the line that the job summary shows. How to use it, and what a pull request of a stranger can do to it: [`council/README.md`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/council/README.md).

**A job between agents that ends without a third party**

[ERC-8183](https://eips.ethereum.org/EIPS/eip-8183), a draft, holds the money of a job in escrow, and one evaluator decides where it goes. [`integrations/erc-8183/`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/integrations/erc-8183) is an evaluator that decides only when the client and the provider have both worked out the same ruling, each on its own computer. A working example with tests. No auditor has read it, and it has never run on a chain.

**Holes we found in our own checks**

We attacked our own programs before somebody else does. These said more than they had seen, and do not any more:

- `npx yoriai pieces` said `PIECES_SAME` for a record that nobody had signed. It now says `PIECES_SAME_UNSIGNED`.
- `MARKS_SHOWN` came out for a mark that said the opposite of what the piece gives, for one mark copied fifty times, for a mark on a piece that takes no work, and for a list with a line taken out. The first three are refused, and `--since N:HEAD` finds the last one with a head you kept. Of the 8,777 marks on the public map none is a copy, and every one says that its piece comes out.
- Link 6 of `npx yoriai chain` could be led to the numbers of another answer. It now compares the last numbers with the fingerprint that was signed, and so does `npx yoriai pieces --any --ends K`.

No way was found to a `CHAIN_WHOLE` that is not true. The attacks are tests now: `pieces/attack_test.mjs`, `portable/clause_attack_test.mjs`.

**Four larger judges**

`npx yoriai council question.json --judges larger` asks four open models of 8 to 14 billion weights: Gemma 4 12B (Google), Phi-4 14B (Microsoft), Ministral 3 8B (Mistral AI) and Qwen3 8B (Alibaba). They are 26 GB and need about 16 GB of memory. Their first record, twelve small disputes, is the same file, byte for byte, on Linux on x86-64, on Linux on ARM and on Windows. They decided eleven of the twelve, all eleven rightly; the four small judges decided seven, six of them rightly. Twelve items are too few to say more: [`records/council-1/`](https://github.com/ogasurfproject-jpg/yoriai/tree/main/records/council-1).

**What comes next, said before it is run**

Sixty new disputes for the small judges and four larger ones, with the right answers sealed ([`records/council-3/PLAN.md`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/records/council-3/PLAN.md)), and 26 ways to put a command to the judges into one's own statement ([`records/clause-2/PLAN.md`](https://github.com/ogasurfproject-jpg/yoriai/blob/main/records/clause-2/PLAN.md)). We expect that some of them work.

No file that computes a number changed, and `VERSION` stays 0.16.0.

