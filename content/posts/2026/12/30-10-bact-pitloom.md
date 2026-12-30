---
title: Pitloom - SBOM generator for AI models and Python projects
date: 2026-12-30 10:48:18 +00:00
tags:
  - bact
  - GitHub Actions
draft: false
repo: https://github.com/bact/pitloom
marketplace: https://github.com/marketplace/actions/pitloom-sbom-generator-for-ai-models-and-python-projects
version: v0.26.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Pitloom is an open-source tool that generates SPDX 3-compliant software bills of materials (SBOMs) for Python applications and AI models. It automatically extracts metadata from various project files, including `setup.cfg`, `setup.py`, and leading AI model formats like PyTorch, ONNX, Safetensors, GGUF, and fastText. The tool provides native Hatchling integration and a GitHub Action to embed SBOMs directly into wheel distributions.
---


Version updated for **https://github.com/bact/pitloom** to version **v0.26.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pitloom-sbom-generator-for-ai-models-and-python-projects) to find the latest changes.

## Action Summary

Pitloom is an open-source tool that generates SPDX 3-compliant software bills of materials (SBOMs) for Python applications and AI models. It automatically extracts metadata from various project files, including `setup.cfg`, `setup.py`, and leading AI model formats like PyTorch, ONNX, Safetensors, GGUF, and fastText. The tool provides native Hatchling integration and a GitHub Action to embed SBOMs directly into wheel distributions.

## What's Changed

Pitloom 0.26.0 changes how an SBOM says where each value comes from, reads more AI model formats, and no longer runs a scanned project's code unless you allow it.

The provenance annotation work is based partly on the *Standardizing AI SBOM Provenance: Lessons From Real-World Implementation* talk given at [Open Source Summit Japan 2026][ossj] on 9 December 2026 ([slides]).

[ossj]: https://youtu.be/mp4ZcDbejso?si=V6jj7Il4QmUxLSbi
[slides]: https://docs.google.com/presentation/d/1617MLMSwwRdvcFAmFlOD-wtFYXKkT5Ssc8tYahOXplc/edit?usp=sharing

### Before you upgrade

- **Make SBOMs and fragments again.** 0.26.0 does not read the provenance that 0.25.2 and earlier wrote. See [what changed](https://bact.github.io/pitloom/metadata-provenance-changes/).
- **Update the licence database**: run `licenseid update --source packaged`. LicenseID 0.11.1 is needed; without this step no `LICENSE` file is matched.
- **A project's own build code needs `--allow-build`.** Without it Pitloom leaves out Hatchling and PDM hooks, setuptools `cmdclass` and similar, and a `WARNING:` names them. See [`--allow-build`](https://bact.github.io/pitloom/allow-build/).

### Highlights

- **Provenance**: each value says how it was found, who states it and from which source; what could not be recorded has a reason.
- **AI models**: TensorFlow Lite and Core ML are read; a model folder is one model with its files; base models are linked. `--provenance-scan` checks weights with Cisco's Model Provenance Kit.
- **Licences**: `--license-variant` and `--read-dependency-license-files`.
- **Messages**: every line follows one pattern and has a code you can look up.
- **Network**: a slow or silent server no longer holds a run up for long.

### Security

Please upgrade if you scan projects you do not trust. Security advisories follow.

**All changes**: [CHANGELOG](https://github.com/bact/pitloom/blob/v0.26.0/CHANGELOG.md)

*A lot of refactoring and tech debt fixing works in this release are assisted by Claude Code under human supervision and review.*

Report issues: https://github.com/bact/pitloom/issues

### Install

**Install for CLI/Python API:**

```shell
pip install -U pitloom
```

**Install for AI coding assistant:**

See the website on how to install [Pitloom AI agent skills](https://bact.github.io/pitloom/agent-skills/) and [the Claude Code plugin](https://bact.github.io/pitloom/claude-code-plugin/).
Try asking the AI agent to _"generate SBOM for this project"_.

## What's changed

* Escape Unicode in test by @bact in https://github.com/bact/pitloom/pull/657
* Add a licence sweep harness and a baseline on main by @bact in https://github.com/bact/pitloom/pull/660
* Add typed licence statements, relations, conclusions by @bact in https://github.com/bact/pitloom/pull/662
* Set the licence near-miss threshold to accepted 0.80 by @bact in https://github.com/bact/pitloom/pull/664
* Keep the strict-check child pytest out of the temp root by @bact in https://github.com/bact/pitloom/pull/665
* Add a digest of the typed licence measurements by @bact in https://github.com/bact/pitloom/pull/673
* Build the licence rulings into the typed modules by @bact in https://github.com/bact/pitloom/pull/676
* Add the claim model as typed shadow code by @bact in https://github.com/bact/pitloom/pull/678
* Add a typed-modules trial to the licence sweep by @bact in https://github.com/bact/pitloom/pull/677
* Teach provenance readers the claim form by @bact in https://github.com/bact/pitloom/pull/679
* Add a before/after sweep for content facts by @bact in https://github.com/bact/pitloom/pull/680
* Build typed claims at the writers of content facts by @bact in https://github.com/bact/pitloom/pull/681
* Plan the content-fact output change; sweep W5 and W9 by @bact in https://github.com/bact/pitloom/pull/682
* Move provenance schema markers to the project's host by @bact in https://github.com/bact/pitloom/pull/683
* Build project-metadata provenance from typed claims by @bact in https://github.com/bact/pitloom/pull/691
* Build dependency and lock-file provenance from typed claims by @bact in https://github.com/bact/pitloom/pull/693
* Write content-fact provenance in the claim form by @bact in https://github.com/bact/pitloom/pull/694
* Record the step 6 answers in the plan pages by @bact in https://github.com/bact/pitloom/pull/695
* State the default lookup and the last step 6 answers by @bact in https://github.com/bact/pitloom/pull/696
* Cover the run-record check, merge and write-out paths by @bact in https://github.com/bact/pitloom/pull/697
* Reassess the roadmap; T14 absorbed by wiring step 7 by @bact in https://github.com/bact/pitloom/pull/698
* Build model-reader provenance from typed claims by @bact in https://github.com/bact/pitloom/pull/699
* Escape display text in conflict records by @bact in https://github.com/bact/pitloom/pull/702
* Write the unification record as unification/2 by @bact in https://github.com/bact/pitloom/pull/703
* Build remote route provenance from typed claims by @bact in https://github.com/bact/pitloom/pull/701
* Build typed claims in the remaining model readers by @bact in https://github.com/bact/pitloom/pull/706
* Add the typed conflict record's JSON form by @bact in https://github.com/bact/pitloom/pull/714
* Build licence provenance entries from typed claims by @bact in https://github.com/bact/pitloom/pull/709
* Rename content type detector, fragment key, dataset field by @bact in https://github.com/bact/pitloom/pull/712
* Write project metadata provenance in the claim form by @bact in https://github.com/bact/pitloom/pull/707
* Add a report of what still uses the old provenance form by @bact in https://github.com/bact/pitloom/pull/716
* Add a one-page summary of the provenance taxonomy by @bact in https://github.com/bact/pitloom/pull/711
* Write model reader provenance in the claim form by @bact in https://github.com/bact/pitloom/pull/717
* Hold project-metadata conflicts as typed records by @bact in https://github.com/bact/pitloom/pull/725
* Print the remaining licence entries from typed claims by @bact in https://github.com/bact/pitloom/pull/719
* Time three linear-time tests by growth ratio by @bact in https://github.com/bact/pitloom/pull/727
* Write dependency provenance in the claim form by @bact in https://github.com/bact/pitloom/pull/721
* Compare model facts, not provenance, across wheel routes by @bact in https://github.com/bact/pitloom/pull/729
* Pin the creation time in the renamed archive tests by @bact in https://github.com/bact/pitloom/pull/730
* Write remote route provenance in the claim form by @bact in https://github.com/bact/pitloom/pull/715
* Generate claim schemas and term pages from core/claim by @bact in https://github.com/bact/pitloom/pull/723
* Write a model's type only when it is observed by @bact in https://github.com/bact/pitloom/pull/726
* Hold dependency version conflicts as typed records by @bact in https://github.com/bact/pitloom/pull/731
* Never write the placeholder UNKNOWN as a project version by @bact in https://github.com/bact/pitloom/pull/732
* Say a pyproject-metadata warning as a coded line by @bact in https://github.com/bact/pitloom/pull/734
* Make timing, route and word checks able to fail by @bact in https://github.com/bact/pitloom/pull/738
* Drop the Fetched note from attribution text not fetched by @bact in https://github.com/bact/pitloom/pull/739
* Escape a pipe or backslash in provenance values by @bact in https://github.com/bact/pitloom/pull/736
* Write a project-relative Source path on every OS by @bact in https://github.com/bact/pitloom/pull/740
* Keep a file name's listed form beside its NFC Source by @bact in https://github.com/bact/pitloom/pull/744
* Fix three tests that fail on main in CI by @bact in https://github.com/bact/pitloom/pull/749
* Rename entry-unusable to entry-unsupported by @bact in https://github.com/bact/pitloom/pull/751
* Type three test helpers for mypy 2.5 by @bact in https://github.com/bact/pitloom/pull/752
* Add the provisional words of model provenance by @bact in https://github.com/bact/pitloom/pull/750
* List model formats with no reader and model directories by @bact in https://github.com/bact/pitloom/pull/755
* Mark a value derived from statements as declared by @bact in https://github.com/bact/pitloom/pull/756
* Make four model provenance words final by @bact in https://github.com/bact/pitloom/pull/757
* Run the Model Provenance Kit with --provenance-scan by @bact in https://github.com/bact/pitloom/pull/758
* Read a local model's config and tokenizer sidecars by @bact in https://github.com/bact/pitloom/pull/759
* Kill a started program's whole tree on Windows by @bact in https://github.com/bact/pitloom/pull/760
* Note that a model conversion is a variant and a descendant by @bact in https://github.com/bact/pitloom/pull/772
* Map dataset roles to nearest true SPDX 3.0.1 type by @bact in https://github.com/bact/pitloom/pull/767
* Time the alias-chain test as a size ratio by @bact in https://github.com/bact/pitloom/pull/773
* Imply a fine-tune's card dataset role by @bact in https://github.com/bact/pitloom/pull/762
* List the SPDX terms the format-gap ledger asks for by @bact in https://github.com/bact/pitloom/pull/774
* Relate serialisations of one model as variants by @bact in https://github.com/bact/pitloom/pull/763
* Read TensorFlow Lite models by @bact in https://github.com/bact/pitloom/pull/764
* Make the URL credential scan linear in embedded mode by @bact in https://github.com/bact/pitloom/pull/741
* Read Core ML models by @bact in https://github.com/bact/pitloom/pull/765
* Refresh roadmap status lines by @bact in https://github.com/bact/pitloom/pull/778
* Fit the linear-time harness to a slow coverage leg by @bact in https://github.com/bact/pitloom/pull/779
* Amend a repeated relationship instead of dropping it by @bact in https://github.com/bact/pitloom/pull/777
* Record each AI model's format with claims by @bact in https://github.com/bact/pitloom/pull/766
* Take a conflict candidate's role from its claim by @bact in https://github.com/bact/pitloom/pull/775
* Time the alias-chain test with the linear-time harness by @bact in https://github.com/bact/pitloom/pull/783
* Map model derivations to SPDX relationships by @bact in https://github.com/bact/pitloom/pull/776
* Push a docs-only main merge after its docs checks by @bact in https://github.com/bact/pitloom/pull/785
* Let the outermost model folder own its files by @bact in https://github.com/bact/pitloom/pull/781
* Refuse file-name characters Windows cannot write by @bact in https://github.com/bact/pitloom/pull/784
* Compare with cached base models in the Provenance Kit by @bact in https://github.com/bact/pitloom/pull/780
* Collect open model-provenance rulings on one page by @bact in https://github.com/bact/pitloom/pull/787
* Remove the PDM discovery build directory after use by @bact in https://github.com/bact/pitloom/pull/788
* Run the discovery cleanup on every exit by @bact in https://github.com/bact/pitloom/pull/790
* Match two spellings through the producer's transform by @bact in https://github.com/bact/pitloom/pull/793
* Fold base models in any letter case, in linear time by @bact in https://github.com/bact/pitloom/pull/792
* Classify value strength once; empty is not stated by @bact in https://github.com/bact/pitloom/pull/795
* A placeholder never conflicts with a real value by @bact in https://github.com/bact/pitloom/pull/796
* Explain how Pitloom reads a stated value by @bact in https://github.com/bact/pitloom/pull/797
* Join one base model stated in two ways; mask its link by @bact in https://github.com/bact/pitloom/pull/799
* Let UNKNOWN give way in the remaining project fields by @bact in https://github.com/bact/pitloom/pull/800
* Mask code and model_key values in URLs, names, versions by @bact in https://github.com/bact/pitloom/pull/801
* Make six provenance words final by @bact in https://github.com/bact/pitloom/pull/802
* Make the last provisional provenance words final by @bact in https://github.com/bact/pitloom/pull/803
* Keep different "other" relationships apart by @bact in https://github.com/bact/pitloom/pull/806
* Use the files beside a model by the rulings by @bact in https://github.com/bact/pitloom/pull/809
* Stop Git cleanly on Ctrl-C and at the time limit by @bact in https://github.com/bact/pitloom/pull/810
* Add a probe corpus of old-form SBOM input by @bact in https://github.com/bact/pitloom/pull/816
* Say that no claim vocabulary word is provisional by @bact in https://github.com/bact/pitloom/pull/818
* Conclude the licence a stated licence family names by @bact in https://github.com/bact/pitloom/pull/819
* Hold licence and pin conflicts as the claim model rules by @bact in https://github.com/bact/pitloom/pull/821
* Mask a masked text the same way twice by @bact in https://github.com/bact/pitloom/pull/822
* Give every package hash a provenance claim by @bact in https://github.com/bact/pitloom/pull/823
* Split the generated message values page in two by @bact in https://github.com/bact/pitloom/pull/824
* Keep run record settings a merge does not know by @bact in https://github.com/bact/pitloom/pull/825
* Record the Git commit read and the address asked for by @bact in https://github.com/bact/pitloom/pull/826
* Carry every licence statement to the SBOM builder by @bact in https://github.com/bact/pitloom/pull/827
* List each message code once in the reference index by @bact in https://github.com/bact/pitloom/pull/828
* Open the closed word lists of the claim schemas by @bact in https://github.com/bact/pitloom/pull/829
* Read each value of a key given twice in a statement by @bact in https://github.com/bact/pitloom/pull/833
* Keep both when merged annotations share an id by @bact in https://github.com/bact/pitloom/pull/834
* Keep a claim shared by fragments whatever their order by @bact in https://github.com/bact/pitloom/pull/835
* Write the loom library's own entries as claims by @bact in https://github.com/bact/pitloom/pull/836
* Record the settings that shape the SBOM by @bact in https://github.com/bact/pitloom/pull/837
* Design a model type check and record the last rulings by @bact in https://github.com/bact/pitloom/pull/841
* Write the enrichment record as claims by @bact in https://github.com/bact/pitloom/pull/840
* Plan the Core ML bundle reader, close open rulings by @bact in https://github.com/bact/pitloom/pull/843
* Find sbom-generate by a base model question by @bact in https://github.com/bact/pitloom/pull/842
* Hold a claim in each conflict candidate by @bact in https://github.com/bact/pitloom/pull/844
* Use reader-model-limit for large companion files by @bact in https://github.com/bact/pitloom/pull/845
* Conclude the licence of the main package by @bact in https://github.com/bact/pitloom/pull/846
* Design one table for reading lists of licences by @bact in https://github.com/bact/pitloom/pull/848
* Rename property model_family to loader_model_type by @bact in https://github.com/bact/pitloom/pull/847
* Record rulings on licence lists and old fragments by @bact in https://github.com/bact/pitloom/pull/849
* Record a Provenance Kit run that is not made by @bact in https://github.com/bact/pitloom/pull/850
* Count only the weights of a Core ML ML Program by @bact in https://github.com/bact/pitloom/pull/851
* Spell every float one way on all routes into the SBOM by @bact in https://github.com/bact/pitloom/pull/852
* Keep the kit's match name in the claim note by @bact in https://github.com/bact/pitloom/pull/853
* Give a model's member files their ID registry ids by @bact in https://github.com/bact/pitloom/pull/855
* Write the registered media type of an HDF5 model file by @bact in https://github.com/bact/pitloom/pull/856
* Read a Core ML .mlpackage on disk by @bact in https://github.com/bact/pitloom/pull/857
* Require LicenseID 0.10.5 by @bact in https://github.com/bact/pitloom/pull/858
* Hold each base-model conflict as typed statements by @bact in https://github.com/bact/pitloom/pull/859
* Read every list of licences by one table by @bact in https://github.com/bact/pitloom/pull/860
* Mask credentials in conflict record values by @bact in https://github.com/bact/pitloom/pull/861
* Note the dependency licence file option on the roadmap by @bact in https://github.com/bact/pitloom/pull/865
* Write model metadata as artifact-metadata/3 by @bact in https://github.com/bact/pitloom/pull/862
* Write conflict/2 for project metadata by @bact in https://github.com/bact/pitloom/pull/863
* Conclude a dependency's licence as the project's by @bact in https://github.com/bact/pitloom/pull/864
* Write file header and content type provenance as claims by @bact in https://github.com/bact/pitloom/pull/866
* Bring the roadmap's licence notes up to date by @bact in https://github.com/bact/pitloom/pull/868
* Repair the tests that reach real hosts by @bact in https://github.com/bact/pitloom/pull/870
* Keep an element in one run record's scope at most by @bact in https://github.com/bact/pitloom/pull/871
* Check URL credentials in 0.25.2 fragment records by @bact in https://github.com/bact/pitloom/pull/869
* Record a field two merged files state differently by @bact in https://github.com/bact/pitloom/pull/873
* Read a recurring claim or value once in the export by @bact in https://github.com/bact/pitloom/pull/874
* Write claim strings in the enrichment skill by @bact in https://github.com/bact/pitloom/pull/875
* Write conflict/2 for a model's base models by @bact in https://github.com/bact/pitloom/pull/877
* List every provenance name with its ruling by @bact in https://github.com/bact/pitloom/pull/872
* Write dependency version conflicts as conflict/2 by @bact in https://github.com/bact/pitloom/pull/878
* Settle the names of the provenance fields by @bact in https://github.com/bact/pitloom/pull/879
* Check the project sweep's coverage by today's names by @bact in https://github.com/bact/pitloom/pull/880
* Rename the licence slots and loom's licence argument by @bact in https://github.com/bact/pitloom/pull/882
* Check agrees pairs; rename reason class to unable by @bact in https://github.com/bact/pitloom/pull/881
* Handle model files whose names are not UTF-8 by @bact in https://github.com/bact/pitloom/pull/883
* Make the document id from the lock's kind and file name by @bact in https://github.com/bact/pitloom/pull/884
* Follow an id a merge drops to the element it keeps by @bact in https://github.com/bact/pitloom/pull/876
* Count every remaining use of the old provenance form by @bact in https://github.com/bact/pitloom/pull/885
* Write the fields of a data set as provenance claims by @bact in https://github.com/bact/pitloom/pull/886
* Keep a bad claim from others to itself by @bact in https://github.com/bact/pitloom/pull/887
* Skill: ask before recording an inferred licence by @bact in https://github.com/bact/pitloom/pull/888
* Name the source of split and caller-given dependencies by @bact in https://github.com/bact/pitloom/pull/889
* Name the kind of a provenance annotation in its id by @bact in https://github.com/bact/pitloom/pull/890
* Declare each licence of a list, and conclude none by @bact in https://github.com/bact/pitloom/pull/867
* Record loom hashes and over-large dataset sizes by @bact in https://github.com/bact/pitloom/pull/891
* Refuse a merged reference of the wrong type by @bact in https://github.com/bact/pitloom/pull/892
* Move one index entry when a merged id changes by @bact in https://github.com/bact/pitloom/pull/893
* Correct the reference pages against the code by @bact in https://github.com/bact/pitloom/pull/894
* Quote the fingerprint error as it is printed by @bact in https://github.com/bact/pitloom/pull/895
* Warn when a licence file and the metadata differ by @bact in https://github.com/bact/pitloom/pull/896
* Name the caller for a version from its own lock list by @bact in https://github.com/bact/pitloom/pull/897
* Drop the made-up source of a licence with no provenance by @bact in https://github.com/bact/pitloom/pull/898
* Add settings for licence variants and dependency files by @bact in https://github.com/bact/pitloom/pull/899
* Write no made-up source label for loom claims by @bact in https://github.com/bact/pitloom/pull/900
* Write the reason class beside every provenance reason by @bact in https://github.com/bact/pitloom/pull/901
* Rename the last two provenance names; close the name ledger by @bact in https://github.com/bact/pitloom/pull/902
* Document how each source's licence list is read by @bact in https://github.com/bact/pitloom/pull/903
* Give a leg of the unit tests 50 minutes by @bact in https://github.com/bact/pitloom/pull/904
* Say what provenance means and list its terms by @bact in https://github.com/bact/pitloom/pull/905
* Correct the skills after running every command by @bact in https://github.com/bact/pitloom/pull/906
* Keep the text beside a masked credential in a merge by @bact in https://github.com/bact/pitloom/pull/907
* Locate ssh authors files by web page; small fixes by @bact in https://github.com/bact/pitloom/pull/908
* Read versioned and stable-ABI library names in wheels by @bact in https://github.com/bact/pitloom/pull/909
* Say what each licence file gave, and read more of them by @bact in https://github.com/bact/pitloom/pull/910
* Read a gzip page in the live licence list test by @bact in https://github.com/bact/pitloom/pull/911
* Keep apart other relationships that say nothing by @bact in https://github.com/bact/pitloom/pull/912
* Fail a broken wheel SBOM; warn of other file hashes by @bact in https://github.com/bact/pitloom/pull/913
* Say the real way out of a stale fragment in a wheel by @bact in https://github.com/bact/pitloom/pull/914
* Make a model file's ids from its content by @bact in https://github.com/bact/pitloom/pull/915
* Write conflict/2 for a package's licences by @bact in https://github.com/bact/pitloom/pull/916
* Sweep what 0.26.0 changes for users by @bact in https://github.com/bact/pitloom/pull/919
* Write a package's licences as claims by @bact in https://github.com/bact/pitloom/pull/918
* Test which skill a request starts by @bact in https://github.com/bact/pitloom/pull/920
* Keep fragment records that use a later release's words by @bact in https://github.com/bact/pitloom/pull/917
* Tell a check that could not run from an invalid SBOM by @bact in https://github.com/bact/pitloom/pull/921
* Decide by typed claims, not by the old provenance text by @bact in https://github.com/bact/pitloom/pull/922
* Record the licence of a model, dataset and file as claims by @bact in https://github.com/bact/pitloom/pull/923
* Do not read a setuptools project's link out of it by @bact in https://github.com/bact/pitloom/pull/924
* Publish the claim schemas and define every term by @bact in https://github.com/bact/pitloom/pull/926
* Check claim records against their published schemas by @bact in https://github.com/bact/pitloom/pull/927
* Check relationship ends against the SPDX 3.1 draft by @bact in https://github.com/bact/pitloom/pull/929
* Compare messages with SBOM records on known problems by @bact in https://github.com/bact/pitloom/pull/925
* Enrich the right one of several models of one name by @bact in https://github.com/bact/pitloom/pull/928
* Skip a run default from a later Pitloom, keep the record by @bact in https://github.com/bact/pitloom/pull/930
* Record why a licence source gave no licence in the SBOM by @bact in https://github.com/bact/pitloom/pull/932
* Say "not checked" when an SPDX file was replaced by @bact in https://github.com/bact/pitloom/pull/934
* Say what changed in each licence of an SBOM's licence by @bact in https://github.com/bact/pitloom/pull/935
* Write lifecycle relationships as SPDX 3.0.1's own class by @bact in https://github.com/bact/pitloom/pull/936
* Compare every hash of two packages in a merge by @bact in https://github.com/bact/pitloom/pull/931
* Record the file hash of a wheel or sdist by @bact in https://github.com/bact/pitloom/pull/937
* Drop two checks that are always the same by @bact in https://github.com/bact/pitloom/pull/938
* Put REUSE on the roadmap by @bact in https://github.com/bact/pitloom/pull/940
* Say when a licence link is broken or licence files differ by @bact in https://github.com/bact/pitloom/pull/939
* Keep apart two licences of one id in a merge by @bact in https://github.com/bact/pitloom/pull/941
* Cover the last lines no test reached by @bact in https://github.com/bact/pitloom/pull/942
* Write a lone surrogate in a fragment statement as text by @bact in https://github.com/bact/pitloom/pull/943
* Refresh the release sweep and its rule tables by @bact in https://github.com/bact/pitloom/pull/944
* Say which installed package the SBOM leaves out by @bact in https://github.com/bact/pitloom/pull/933
* State composed URLs and purls once, as run-record defaults by @bact in https://github.com/bact/pitloom/pull/945
* Number the steps of a licence by its place in the value by @bact in https://github.com/bact/pitloom/pull/946
* Plan what goes into 0.26.0, 0.26.1 and 0.26.2 by @bact in https://github.com/bact/pitloom/pull/947
* Test a comment that held only entries a merge drops by @bact in https://github.com/bact/pitloom/pull/948
* Note what moved out of 0.26.0 by @bact in https://github.com/bact/pitloom/pull/949
* Refuse unconfirmed Hub paths; no hash with unread files by @bact in https://github.com/bact/pitloom/pull/950
* Read package details where loom env lists the packages by @bact in https://github.com/bact/pitloom/pull/951
* Say why no licence is concluded, or used by @bact in https://github.com/bact/pitloom/pull/952
* Link the provenance terms from README and docs by @bact in https://github.com/bact/pitloom/pull/953
* Write dataset creators and sources with SPDX's own terms by @bact in https://github.com/bact/pitloom/pull/954
* Run no module of the current directory in child processes by @bact in https://github.com/bact/pitloom/pull/955
* Fix message levels and texts found by the message review by @bact in https://github.com/bact/pitloom/pull/956
* Give no hash or package URL that the input does not support by @bact in https://github.com/bact/pitloom/pull/957
* Declare a model card's licence that differs from the file's by @bact in https://github.com/bact/pitloom/pull/958
* Plan the known security points for 0.26.0 by @bact in https://github.com/bact/pitloom/pull/959
* Correct what is said about lock files by @bact in https://github.com/bact/pitloom/pull/960
* Refuse to embed in a wheel with no RECORD by @bact in https://github.com/bact/pitloom/pull/961
* Keep passwords in requirements out of the SBOM by @bact in https://github.com/bact/pitloom/pull/962
* Name each input that cannot be read, and go on by @bact in https://github.com/bact/pitloom/pull/963
* Say which environment loom env describes by @bact in https://github.com/bact/pitloom/pull/964
* Say what each option really does, once by @bact in https://github.com/bact/pitloom/pull/965
* Mark the provenance terms Pitloom does not write by @bact in https://github.com/bact/pitloom/pull/966
* Say downgrades, empty repositories and dataset faults by @bact in https://github.com/bact/pitloom/pull/967
* Hold a Git redirect to the rules of its first URL by @bact in https://github.com/bact/pitloom/pull/968
* Mask credentials in more forms of URL and message text by @bact in https://github.com/bact/pitloom/pull/969
* Read nothing a redirect to ftp leads to by @bact in https://github.com/bact/pitloom/pull/970
* Say when a version needs a build; name the right env by @bact in https://github.com/bact/pitloom/pull/971
* Tick the security items done for 0.26.0 by @bact in https://github.com/bact/pitloom/pull/972
* Correct dependency and environment message lines by @bact in https://github.com/bact/pitloom/pull/973
* Keep a hostile file from slowing or ending Pitloom by @bact in https://github.com/bact/pitloom/pull/974
* Correct installed-package and extra-gate reporting by @bact in https://github.com/bact/pitloom/pull/975
* Say model messages plainly by @bact in https://github.com/bact/pitloom/pull/976
* Small follow-ups to the dependency and licence work by @bact in https://github.com/bact/pitloom/pull/977
* Study licence texts whose terms are altered by @bact in https://github.com/bact/pitloom/pull/979
* Warn of a project with no name and fix message details by @bact in https://github.com/bact/pitloom/pull/978
* Say that a wheel holds its SBOM when a later step fails by @bact in https://github.com/bact/pitloom/pull/980
* Hold every licence as typed claims only by @bact in https://github.com/bact/pitloom/pull/981
* Read a licence file as one only if its whole text is there by @bact in https://github.com/bact/pitloom/pull/982
* Decide on a long timing run after the short ones by @bact in https://github.com/bact/pitloom/pull/983
* Correct the user pages against the code by @bact in https://github.com/bact/pitloom/pull/984
* Correct the Git URL pages against the code by @bact in https://github.com/bact/pitloom/pull/986
* Note Magika 2.0 for model file detection by @bact in https://github.com/bact/pitloom/pull/988
* Plan the releases after 0.26.0 by @bact in https://github.com/bact/pitloom/pull/989
* Refuse free text as a library caller's provenance entry by @bact in https://github.com/bact/pitloom/pull/985
* Note the model readers as a package of their own by @bact in https://github.com/bact/pitloom/pull/990
* Correct the skills and the licence database advice by @bact in https://github.com/bact/pitloom/pull/987
* Remove the provenance form of 0.25.2 and earlier by @bact in https://github.com/bact/pitloom/pull/991
* Fix six faults found while reading the docs by @bact in https://github.com/bact/pitloom/pull/995
* Require LicenseID 0.11.1 by @bact in https://github.com/bact/pitloom/pull/996
* Start provenance markers at 1; drop the 0.25.2 form by @bact in https://github.com/bact/pitloom/pull/997
* Stop reading 0.25.2 Role marker lines as claims by @bact in https://github.com/bact/pitloom/pull/999
* Warn of access tokens in Pitloom's own provenance by @bact in https://github.com/bact/pitloom/pull/1000
* Stop asking a PyPI that does not answer by @bact in https://github.com/bact/pitloom/pull/1003
* Do not repeat work for each file, author or licence by @bact in https://github.com/bact/pitloom/pull/1004
* Limit authors file fetches; no text type for models by @bact in https://github.com/bact/pitloom/pull/1005
* Run project code only with --allow-build by @bact in https://github.com/bact/pitloom/pull/1006

**Full Changelog**: https://github.com/bact/pitloom/compare/v0.25.2...v0.26.0
