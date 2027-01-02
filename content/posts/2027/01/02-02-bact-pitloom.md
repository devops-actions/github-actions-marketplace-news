---
title: "Pitloom - SBOM generator for AI models and Python projects"
date: 2027-01-02 02:50:15 +00:00
tags:
  - "bact"
  - GitHub Actions
draft: false
repo: "https://github.com/bact/pitloom"
marketplace: "https://github.com/marketplace/actions/pitloom-sbom-generator-for-ai-models-and-python-projects"
version: "v0.26.1"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "**Pitloom** is an open-source tool that generates Software Bills of Materials (SBOMs) for Python applications and AI models using SPDX 3.0 standards. It automatically extracts metadata from various project files, including Python's `[project]` table, Poetry, setuptools, PyTorch, ONNX, Safetensors, GGUF, and fastText formats. The tool integrates seamlessly with Hatchling build hooks, making it easy to embed SBOMs into your Python packages and AI models directly into wheel distributions under the `.dist-info/sboms` directory. Pitloom is designed to enhance software supply chain transparency without disrupting the build process and provides comprehensive metadata extraction capabilities through its various extras."
---


Version updated for **https://github.com/bact/pitloom** to version **v0.26.1**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pitloom-sbom-generator-for-ai-models-and-python-projects) to find the latest changes.

## Action Summary

**Pitloom** is an open-source tool that generates Software Bills of Materials (SBOMs) for Python applications and AI models using SPDX 3.0 standards. It automatically extracts metadata from various project files, including Python's `[project]` table, Poetry, setuptools, PyTorch, ONNX, Safetensors, GGUF, and fastText formats. The tool integrates seamlessly with Hatchling build hooks, making it easy to embed SBOMs into your Python packages and AI models directly into wheel distributions under the `.dist-info/sboms` directory. Pitloom is designed to enhance software supply chain transparency without disrupting the build process and provides comprehensive metadata extraction capabilities through its various extras.

## What's Changed

Pitloom 0.26.1 concludes a licence only where sources agree, limits what it reads from projects and archives, and reads versions and metadata more accurately. Please upgrade if you scan projects you do not trust.

**Install for CLI/Python API:**

```shell
pip install -U pitloom
```

After upgrading, run `licenseid update --source packaged`.

Default SBOM file names now follow the wheel's name. A project's own version pattern needs `--allow-build`.

## What's changed

* Correct the v0.26.0 record and add the Action test by @bact in https://github.com/bact/pitloom/pull/1009
* Ask for the version of pipdeptree once for each run by @bact in https://github.com/bact/pitloom/pull/1012
* Do not run a PDM project's own version pattern by default by @bact in https://github.com/bact/pitloom/pull/1014
* Read a setuptools attr: version as setuptools does by @bact in https://github.com/bact/pitloom/pull/1015
* Read no licence from a text with a changed word by @bact in https://github.com/bact/pitloom/pull/1016
* Keep one commit's SWHID when a merge joins two by @bact in https://github.com/bact/pitloom/pull/1022
* Read an installed folder that names two packages by @bact in https://github.com/bact/pitloom/pull/1021
* Use an installed version only if the lock holds it by @bact in https://github.com/bact/pitloom/pull/1024
* Say no-reference when the model kit had nothing to compare by @bact in https://github.com/bact/pitloom/pull/1025
* Quote the address that holds a credential in its line by @bact in https://github.com/bact/pitloom/pull/1023
* Read setup.py and setup.cfg closer to what builds give by @bact in https://github.com/bact/pitloom/pull/1028
* Read -or-later from a notice above a GNU licence text by @bact in https://github.com/bact/pitloom/pull/1029
* Test the length cap of a Hatch code version by @bact in https://github.com/bact/pitloom/pull/1031
* Record how references to one dataset differ by @bact in https://github.com/bact/pitloom/pull/1030
* Split the page of licence decision rules by @bact in https://github.com/bact/pitloom/pull/1033
* Time the licence notice test by the shared helper by @bact in https://github.com/bact/pitloom/pull/1034
* Read an "other" beside named licences in a model card by @bact in https://github.com/bact/pitloom/pull/1035
* Say PDM's unread version only when none is found by @bact in https://github.com/bact/pitloom/pull/1032
* Refuse nameless projects and wrong project paths clearly by @bact in https://github.com/bact/pitloom/pull/1036
* Give the notes their pull request numbers by @bact in https://github.com/bact/pitloom/pull/1037
* Cut long values safely and read two older Keras layouts by @bact in https://github.com/bact/pitloom/pull/1040
* Name an unreadable sdist, keep an over-cap dependency by @bact in https://github.com/bact/pitloom/pull/1041
* Read a wheel's own licence files by @bact in https://github.com/bact/pitloom/pull/1042
* Close small gaps in licence conclusions by @bact in https://github.com/bact/pitloom/pull/1043
* Name a Hub rate limit in the live tests by @bact in https://github.com/bact/pitloom/pull/1044
* Say which files magika fails on by @bact in https://github.com/bact/pitloom/pull/1045
* Conclude a local model's licence from its folder's files by @bact in https://github.com/bact/pitloom/pull/1046
* Compare a Hub model's card with its licence files by @bact in https://github.com/bact/pitloom/pull/1047
* Read a limit in the last holder's name as a near miss by @bact in https://github.com/bact/pitloom/pull/1048
* Limit what the repository's workflows can write by @bact in https://github.com/bact/pitloom/pull/1049
* Keep "or later" of a GNU licence named in words by @bact in https://github.com/bact/pitloom/pull/1050
* Mask, escape and cap more text from scanned files by @bact in https://github.com/bact/pitloom/pull/1051
* Apply a project's Hatch version pattern with --allow-build by @bact in https://github.com/bact/pitloom/pull/1052
* Conclude no licence beside a licence file not read by @bact in https://github.com/bact/pitloom/pull/1053
* Limit archive names and headers; find tokens in any text by @bact in https://github.com/bact/pitloom/pull/1054
* Limit an archive's member count and unpacked size by @bact in https://github.com/bact/pitloom/pull/1055
* Add a 120-second time limit for reading a project's files by @bact in https://github.com/bact/pitloom/pull/1056
* Limit how long local tools are waited for by @bact in https://github.com/bact/pitloom/pull/1057
* Let a licence file outside the project have no effect by @bact in https://github.com/bact/pitloom/pull/1058
* Embed in packed wheels again, and limit the RECORD read by @bact in https://github.com/bact/pitloom/pull/1063
* Require LicenseID 0.11.3 by @bact in https://github.com/bact/pitloom/pull/1064
* Name the default SBOM file as the wheel is named by @bact in https://github.com/bact/pitloom/pull/1065



**Full Changelog**: https://github.com/bact/pitloom/compare/v0.26.0...v0.26.1
