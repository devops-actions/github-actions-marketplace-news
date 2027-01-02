---
title: "lgtmaybe"
date: 2027-01-01 23:16:26 +00:00
tags:
  - "MattJColes"
  - GitHub Actions
draft: false
repo: "https://github.com/MattJColes/lgtmaybe"
marketplace: "https://github.com/marketplace/actions/lgtmaybe"
version: "lgtmaybe-v4.17.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "lgtmaybe is a GitHub Action that automates code reviews by analyzing Git diffs. It uses AI models to identify potential issues such as logic errors, security vulnerabilities, and non-compliant documentation. The action supports multiple providers (GitHub, GitLab, Gitea, Forgejo, Azure DevOps) and allows for both local and remote review scenarios. Users can either use coding agents or run the CLI directly on their machines with ollama models to perform reviews."
---


Version updated for **https://github.com/MattJColes/lgtmaybe** to version **lgtmaybe-v4.17.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lgtmaybe) to find the latest changes.

## Action Summary

lgtmaybe is a GitHub Action that automates code reviews by analyzing Git diffs. It uses AI models to identify potential issues such as logic errors, security vulnerabilities, and non-compliant documentation. The action supports multiple providers (GitHub, GitLab, Gitea, Forgejo, Azure DevOps) and allows for both local and remote review scenarios. Users can either use coding agents or run the CLI directly on their machines with ollama models to perform reviews.

## What's Changed

## [4.17.0](https://github.com/MattJColes/lgtmaybe/compare/lgtmaybe-v4.16.0...lgtmaybe-v4.17.0) (2027-01-01)


### Features

* **azure-devops:** support PR labels on the Azure DevOps adapter ([#1216](https://github.com/MattJColes/lgtmaybe/issues/1216)) ([bfead56](https://github.com/MattJColes/lgtmaybe/commit/bfead566ccc3f318c66ffaf105f52afc3e9d2921))
* **cli:** add lgtmaybe doctor setup diagnostics ([#1161](https://github.com/MattJColes/lgtmaybe/issues/1161)) ([ce6b127](https://github.com/MattJColes/lgtmaybe/commit/ce6b127ed512fc2c79e22d62e64ea64a187d9912))
* **cli:** config show with layer provenance and --defaults ([#1168](https://github.com/MattJColes/lgtmaybe/issues/1168)) ([874ddc4](https://github.com/MattJColes/lgtmaybe/commit/874ddc41fb8d4cff34e93894a92cd044e4c3a40b))
* **cli:** curate config set keys with did-you-mean ([#1164](https://github.com/MattJColes/lgtmaybe/issues/1164)) ([5201638](https://github.com/MattJColes/lgtmaybe/commit/52016382340783b544975f7eeac91a45a1f4af28))
* **gitlab:** skip a rebased head whose diff is unchanged ([#1214](https://github.com/MattJColes/lgtmaybe/issues/1214)) ([da4d627](https://github.com/MattJColes/lgtmaybe/commit/da4d62772294a66284d753d2b82141a072ab09bd))


### Bug Fixes

* **astgrep:** resolve Python module and class constants as symbols ([#1213](https://github.com/MattJColes/lgtmaybe/issues/1213)) ([1a0a949](https://github.com/MattJColes/lgtmaybe/commit/1a0a949c8252eb0dd30e8c2f5aa542ebc3ba3522))
* **azure:** post finding threads against the common commit comparison ([#1186](https://github.com/MattJColes/lgtmaybe/issues/1186)) ([5304215](https://github.com/MattJColes/lgtmaybe/commit/530421514751568eccad75dd46398f6a209048c3))
* **cli:** apply fast preset reflect sibling to the review config ([#1165](https://github.com/MattJColes/lgtmaybe/issues/1165)) ([247d878](https://github.com/MattJColes/lgtmaybe/commit/247d878f84579d1f32698203e0af9719e9d55d36))
* **cli:** keep a configured api_base when config init re-runs for the same provider ([#1202](https://github.com/MattJColes/lgtmaybe/issues/1202)) ([83f261e](https://github.com/MattJColes/lgtmaybe/commit/83f261e7f80c77e1063c26ad3e63c1e53bde299e))
* **cli:** redact registered secrets from failure notices and CLI errors ([#1169](https://github.com/MattJColes/lgtmaybe/issues/1169)) ([15ae054](https://github.com/MattJColes/lgtmaybe/commit/15ae054b21cc6cfcba9525c0f37ead2a9969efbd))
* **comments:** escape overview author and markdown links in prose ([#1180](https://github.com/MattJColes/lgtmaybe/issues/1180)) ([83e94e7](https://github.com/MattJColes/lgtmaybe/commit/83e94e7c60151761984f84528935b073c83bf399))
* **config:** never echo config values in validation errors ([#1172](https://github.com/MattJColes/lgtmaybe/issues/1172)) ([ad8a9a6](https://github.com/MattJColes/lgtmaybe/commit/ad8a9a6f72d2225e3b8ba3ab308b9b52e8f811e5))
* **config:** report a corrupt user config as a clean error ([#1193](https://github.com/MattJColes/lgtmaybe/issues/1193)) ([e624e4e](https://github.com/MattJColes/lgtmaybe/commit/e624e4ee6c24bbc5db498ce3ca0e5342e469de08))
* **config:** validate grouped field validators in config set ([#1194](https://github.com/MattJColes/lgtmaybe/issues/1194)) ([60c1b01](https://github.com/MattJColes/lgtmaybe/commit/60c1b01d263bf8b56967ecc70ec44b722501a93a))
* **contradictions:** parse shown lines with the shared diff walker ([#1197](https://github.com/MattJColes/lgtmaybe/issues/1197)) ([3aa622d](https://github.com/MattJColes/lgtmaybe/commit/3aa622d6731bfa5a5dfb3a7be5e01de3cf226a28))
* **diff:** keep trailing-newline changes in built patches and reversed text ([#1187](https://github.com/MattJColes/lgtmaybe/issues/1187)) ([eb7a764](https://github.com/MattJColes/lgtmaybe/commit/eb7a764d9c32d158be83624db3a9f9710485d271))
* **doctor:** accept the LGTMAYBE_API_KEY override ([#1201](https://github.com/MattJColes/lgtmaybe/issues/1201)) ([457f5d8](https://github.com/MattJColes/lgtmaybe/commit/457f5d8930fc29c6199f9924c0f1bb34d04b356a))
* **engine:** cap stated intent and spec claims, reserve per-batch blocks in the batch budget ([#1173](https://github.com/MattJColes/lgtmaybe/issues/1173)) ([4f26697](https://github.com/MattJColes/lgtmaybe/commit/4f2669712fbb64a1ae900de98129dba738301b53))
* **engine:** carry static-analysis hints for files cut by the cap ([#1211](https://github.com/MattJColes/lgtmaybe/issues/1211)) ([cd3af9e](https://github.com/MattJColes/lgtmaybe/commit/cd3af9e1f5b42f76e0622863b91b2319ae52dc11))
* **engine:** keep deterministic co-change findings when every model call fails ([#1183](https://github.com/MattJColes/lgtmaybe/issues/1183)) ([1f69739](https://github.com/MattJColes/lgtmaybe/commit/1f69739a596132e23b5903343a3b2a45c3df385d))
* **engine:** redact armored PGP private key blocks ([#1171](https://github.com/MattJColes/lgtmaybe/issues/1171)) ([a585023](https://github.com/MattJColes/lgtmaybe/commit/a585023d96439df1260b8ef821f917376926e427))
* **engine:** redact finding JSON and repair replies before sending to a model ([#1170](https://github.com/MattJColes/lgtmaybe/issues/1170)) ([9df71af](https://github.com/MattJColes/lgtmaybe/commit/9df71af31be2affecdf78ef165ef9d7bd9dffefb))
* **engine:** run the no-lens guard after evidence-gated lenses are added ([#1182](https://github.com/MattJColes/lgtmaybe/issues/1182)) ([1231218](https://github.com/MattJColes/lgtmaybe/commit/123121832d755efe8d894a49c80d3f365b0344e1))
* **engine:** snap anchors quoted from the neutralised diff ([#1178](https://github.com/MattJColes/lgtmaybe/issues/1178)) ([39a0584](https://github.com/MattJColes/lgtmaybe/commit/39a058472d062a31031ea2ef9a12b32b94943ef8))
* **gitea:** bind inline reviews to the reviewed head commit ([#1200](https://github.com/MattJColes/lgtmaybe/issues/1200)) ([cae1d7a](https://github.com/MattJColes/lgtmaybe/commit/cae1d7a30419fe59edaa0ce5d079553b3557e3d5))
* **gitea:** paginate conversation and review comment listings ([#1185](https://github.com/MattJColes/lgtmaybe/issues/1185)) ([2ea5d48](https://github.com/MattJColes/lgtmaybe/commit/2ea5d48e5fbb9abbec800babc857cc3df95dff77))
* **github:** keep the prior review watermark on an incomplete update ([#1175](https://github.com/MattJColes/lgtmaybe/issues/1175)) ([13e880a](https://github.com/MattJColes/lgtmaybe/commit/13e880a757109cbe3a0461f2a0088d702e17a25d))
* **github:** post new inline comments before replacing the summary ([#1204](https://github.com/MattJColes/lgtmaybe/issues/1204)) ([b0b7f4d](https://github.com/MattJColes/lgtmaybe/commit/b0b7f4d364e682bf35b81093b1dbc79aaf8726a6))
* **github:** resolve relative pagination Link targets ([#1199](https://github.com/MattJColes/lgtmaybe/issues/1199)) ([295094b](https://github.com/MattJColes/lgtmaybe/commit/295094b14d3c010d63e576e832ee2374939c6dce))
* **github:** retry rate-limited file reads and surface auth failures ([#1205](https://github.com/MattJColes/lgtmaybe/issues/1205)) ([c9c2573](https://github.com/MattJColes/lgtmaybe/commit/c9c2573fe3fddf959b8b8e6b2d442e473c01e033))
* **lenses:** keep an explicit categories list out of the fast preset grouping ([#1181](https://github.com/MattJColes/lgtmaybe/issues/1181)) ([1bcd421](https://github.com/MattJColes/lgtmaybe/commit/1bcd421fc5260ade15a8f231fbf2ad84b498fc49))
* **notices:** fall back on any summary_template format error ([#1189](https://github.com/MattJColes/lgtmaybe/issues/1189)) ([8ee9f58](https://github.com/MattJColes/lgtmaybe/commit/8ee9f58b8c8986266515629630714b2a946d711c))
* **parse:** do not let a quoted empty envelope hide real findings ([#1177](https://github.com/MattJColes/lgtmaybe/issues/1177)) ([a8abc1d](https://github.com/MattJColes/lgtmaybe/commit/a8abc1d85265d6f2c14daaa1acc690f46aa22e3b))
* **parse:** do not read a trailing prose bracket as truncation ([#1198](https://github.com/MattJColes/lgtmaybe/issues/1198)) ([1f4e114](https://github.com/MattJColes/lgtmaybe/commit/1f4e114526acfb0b3abd8a39d831faef6b5d3081))
* **providers:** honour OLLAMA_API_BASE for ollama ([#1188](https://github.com/MattJColes/lgtmaybe/issues/1188)) ([f44407a](https://github.com/MattJColes/lgtmaybe/commit/f44407a11871b299483c971985bc0fd2163431db))
* **providers:** store rejected params immutably so shared reads cannot race ([#1192](https://github.com/MattJColes/lgtmaybe/issues/1192)) ([9fbce3c](https://github.com/MattJColes/lgtmaybe/commit/9fbce3cc0e7e8bbe57649ff7a624f080fcf8db9e))
* **recovery:** bound the lower-effort ladder on a recovery call ([#1184](https://github.com/MattJColes/lgtmaybe/issues/1184)) ([87f1386](https://github.com/MattJColes/lgtmaybe/commit/87f1386bf044b4c8fb2813472ece5246e8312a8e))
* **reflect:** accept a deferral row that omits keep ([#1203](https://github.com/MattJColes/lgtmaybe/issues/1203)) ([20e8555](https://github.com/MattJColes/lgtmaybe/commit/20e8555cd5575c42b21685e00ffcd3f26b92fb29))
* **reflect:** accept a quoted fragment repeated on one line ([#1195](https://github.com/MattJColes/lgtmaybe/issues/1195)) ([8618c35](https://github.com/MattJColes/lgtmaybe/commit/8618c35a17335bc6592caa6aa2fa36887b867208))
* **reflect:** charge grounding wrapper prose and fetched headers to the budget ([#1210](https://github.com/MattJColes/lgtmaybe/issues/1210)) ([5f9b841](https://github.com/MattJColes/lgtmaybe/commit/5f9b841ed49af0dc688451095306cca00f26915d))
* **repair:** fit the reformat reply inside max_input_tokens ([#1208](https://github.com/MattJColes/lgtmaybe/issues/1208)) ([e58476d](https://github.com/MattJColes/lgtmaybe/commit/e58476dda8e8e6d51df7614c4ae5ff025c345e82))
* **retrieval:** size fetched context to what the rerun request has left ([#1209](https://github.com/MattJColes/lgtmaybe/issues/1209)) ([fff5a34](https://github.com/MattJColes/lgtmaybe/commit/fff5a34255bc0a39fde37afa0696ba046cd7720c))
* **risk:** apply core paths to files without an importer count ([#1167](https://github.com/MattJColes/lgtmaybe/issues/1167)) ([81cc51a](https://github.com/MattJColes/lgtmaybe/commit/81cc51a97c9c8a6d1b3415f18e1336cb8d13cc64))
* **selftalk:** require a self-reference before dropping corrupted-output prose ([#1190](https://github.com/MattJColes/lgtmaybe/issues/1190)) ([edd217b](https://github.com/MattJColes/lgtmaybe/commit/edd217b7ff677289ec62e788a7c4448253a34f6f))
* **slash:** stop a one-line code fence hiding an /ask JSON envelope ([#1191](https://github.com/MattJColes/lgtmaybe/issues/1191)) ([3e8deeb](https://github.com/MattJColes/lgtmaybe/commit/3e8deebbc94fd1a856ba6118d20e894d2d747d3d))
* **specs:** ignore specs a PR deletes or archives ([#1174](https://github.com/MattJColes/lgtmaybe/issues/1174)) ([c29ec81](https://github.com/MattJColes/lgtmaybe/commit/c29ec81d2a1135f1103e68a451ca6f4d47c350e4))
* **static-analysis:** skip corpus paths the OS refuses to write ([#1206](https://github.com/MattJColes/lgtmaybe/issues/1206)) ([6de34d6](https://github.com/MattJColes/lgtmaybe/commit/6de34d6e959b867cf1a9051c15ef2b6a54e0835e))
* **syntax:** catch parameter redeclaration in single-parameter arrow functions ([#1196](https://github.com/MattJColes/lgtmaybe/issues/1196)) ([757bb05](https://github.com/MattJColes/lgtmaybe/commit/757bb05bcdcf72d0894143f9153708366a70b4fe))
* **triage:** escalate files whose diff carries a redacted secret ([#1176](https://github.com/MattJColes/lgtmaybe/issues/1176)) ([d4bfbdd](https://github.com/MattJColes/lgtmaybe/commit/d4bfbdddb2f097752b80cab8d17f5ab9e22091b4))
* **triage:** fit the candidate prompt inside max_input_tokens ([#1207](https://github.com/MattJColes/lgtmaybe/issues/1207)) ([8ec4d3f](https://github.com/MattJColes/lgtmaybe/commit/8ec4d3fcb15f0429979f898065050063bd3bb552))
* **worktree:** accept a path differing only in case on a case-insensitive volume ([#1212](https://github.com/MattJColes/lgtmaybe/issues/1212)) ([004fcee](https://github.com/MattJColes/lgtmaybe/commit/004fceeb33a07e92effbd867d0afc18096cd8dd6))

<!-- lgtmaybe-contributors -->
### Contributors

Thanks to @MattJColes and @alexbouvb for this release.
<!-- lgtmaybe-contributors -->

