---
title: "Mutagate"
date: 2027-01-01 23:11:28 +00:00
tags:
  - "Aadharsh21"
  - GitHub Actions
draft: false
repo: "https://github.com/Aadharsh21/Mutagate"
marketplace: "https://github.com/marketplace/actions/mutagate"
version: "v0.1.5"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Mutagate automates the process of identifying and proving gaps in test coverage by injecting small bugs (mutants) into lines modified in a pull request. It helps developers understand which changes introduced potential vulnerabilities without running additional tests, ensuring that all critical issues are detected before merging code into the main branch."
---


Version updated for **https://github.com/Aadharsh21/Mutagate** to version **v0.1.5**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mutagate) to find the latest changes.

## Action Summary

Mutagate automates the process of identifying and proving gaps in test coverage by injecting small bugs (mutants) into lines modified in a pull request. It helps developers understand which changes introduced potential vulnerabilities without running additional tests, ensuring that all critical issues are detected before merging code into the main branch.

## What's Changed


### Added

- `testScript` in `mutagate.config.json`: the package.json script that runs the tests, `test` by
  default. Use it when a project has several test setups, such as `"testScript": "test:unit"`. When
  the tests cannot run, the message now names the scripts that start Vitest or Jest.
- When the test script calls several scripts that run tests, the report names the ones Mutagate did
  not run, because planted bugs only those would catch are counted as missed. The JSON report has them
  in `otherTestScripts`.

### Fixed

- Mutagate now follows a `test` script that calls other scripts (`npm run test:unit`, `pnpm test:node
&& pnpm test:edge`, `run-s test:*`) and starts the runner with their config. It used to start it
  with none, so the first run failed.
- It also keeps the flags in the script that choose the tests: `--root`, `--dir`, `--project`,
  `--environment` and `--mode` for Vitest, `--rootDir`, `--projects`, `--selectProjects`,
  `--testEnvironment` and `--preset` for Jest. It used to keep only `--config`.
- ES-module Jest started as `node --experimental-vm-modules node_modules/jest/bin/jest.js` or with
  `NODE_OPTIONS="$NODE_OPTIONS --experimental-vm-modules"` now runs.
- With Vitest 2, 3 and 4.0, a run no longer stops with "The test runner wrote no report" because some
  test, related or not, imports a file Vite cannot parse. `vitest related` fails on that even when the
  tests pass; Mutagate then picks the tests from the imports.
- In a project with both Vitest and Jest, Mutagate uses the one the test script starts.
- The error quoted when the runner stops is found when the runner prints it in color.


