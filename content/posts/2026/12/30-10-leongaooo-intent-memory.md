---
title: intent-memory judgment gate
date: 2026-12-30 10:42:46 +00:00
tags:
  - leongaooo
  - GitHub Actions
draft: false
repo: https://github.com/leongaooo/intent-memory
marketplace: https://github.com/marketplace/actions/intent-memory-judgment-gate
version: v0.7.37
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  intent-memory is a local code review tool that keeps track of previous judgments made by the agent to ensure no collisions with existing logic during code changes. It allows developers to check if their changes would conflict with recorded rules or exceptions without making any actual modifications. The action is completely self-contained and does not require installation, service setup, or network connections.
---


Version updated for **https://github.com/leongaooo/intent-memory** to version **v0.7.37**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/intent-memory-judgment-gate) to find the latest changes.

## Action Summary

intent-memory is a local code review tool that keeps track of previous judgments made by the agent to ensure no collisions with existing logic during code changes. It allows developers to check if their changes would conflict with recorded rules or exceptions without making any actual modifications. The action is completely self-contained and does not require installation, service setup, or network connections.

## What's Changed

- release: 0.7.37（gate 弱匹配标记 + 首跑路径加固累计）
- fix: 预算刚好用光时不再留一个空的「通用：」小标题
- fix: 站在仓库里 project 没给 --workspace 时绑当前目录，别建不绑目录的死项目
- fix: 中文名仓库不再静默建成 this-repo——先借目录名，折不出来就要 --id
- chore: 项目未登记报错补一句——照 templates 跑时 example-product 要换成自己的 id
- test: show 的报错认新中文措辞（合并 messages-zh 后对齐）
- merge docs/demo-and-threshold-numbers
- merge fix/check-authorize-first
- merge fix/root-after-subcommand
- merge fix/gate-project
- merge fix/hook-conditions
- merge fix/review-pr-context
- merge fix/show-resolves-cwd
- merge fix/brief-global
- merge fix/mcp-learn-boundaries
- merge fix/assets-cwd-scope
- merge fix/capability-errors
- merge fix/import-scan-consolidated
- merge fix/messages-zh
- merge fix/asset-example
- feat(import): boundary 样本一条命令进库，文档命令测试认两级子命令
- docs(week): 证据页补「边界最容易丢在哪」，边界样本测试落到 assess 真判断上
- feat(action): CI summary 里也标 weak match，红得弱就说清依据与消掉的办法
- docs: action.md 的边界一节加提交口，WEEKLY 记今天两条
- feat(gate): 只靠一个词判红时标 weak_match，并说清怎么消掉；不拿召回换好看的数字
- feat: 开一个别人能直接交的「边界样本」入口
- feat(assets): asset-save / asset-use 补 --example，模板打出来就能存能记
- fix(import): 合并扫描三支（目录识别 / 按当前目录认项目 / 空结果分四档）
- fix(capabilities): 资产契约一次把缺的都说完，空列表不再报成类型错
- assets: 站在已登记的仓库里查资产，按当前目录认项目
- mcp: 缺条件例外就拒，不再替用户编一句"明说过的场景"
- brief: 给宿主一条显式的「只看跨项目判断」
- fix: show 站在已登记的仓库里就该按这个仓库找
- fix(review_pr): 撞上判断时把「为什么定」和「原文」一起贴出来
- hook: 会话注入的那一行带上条件，PR 评论也一样
- docs: action.md 补一节「边界怎么写」，把调查的数字接成可照抄的写法
- docs: 主页中英加第五问指到新长文，站点版本标注跟到 0.7.36
- docs: WEEKLY 记一条：规则文件实测、长文双页、Discussion #84
- docs: 长文《每二十八个规则，只有一个写了它什么时候不成立》中英双页
- feat(evals): 加一份可复现的规则文件调查：228 个 AGENTS.md/CLAUDE.md，例外只占 3.5%
- fix: check --workflow 打出来的门禁带上本仓库的项目 id
- fix: `--root` 写在子命令后面也收下（intent check --root <库>）
- ci: 打印出的 intent-gate.yml 过 actionlint，打印逻辑坏了本仓库就红
- test: quickstart 五行在临时目录里真跑一遍，文档与测试互相钉住
- Merge main (0.7.36) into fix/messages-zh
- fix: 读文件、导出、报告落盘三处报错说人话：坏 JSON、库外路径、写不进的目录
- fix: import 与 check 的五条报错说人话：候选表、scope、缺库、缺事件、判断对不上账
- fix: check 撞到索引落后 / 版本号落后时说人话，并让 --repair 真能修
- fix: 落事件时四条闸门说人话：未登记项目、找不到替代对象、归属对不上、祖先 id 写错
- fix: show --id 查不到时说清哪个 id、库里现有哪些、属于哪个项目
- fix: --project 指到不存在的项目时，说出写错的 id、已登记的项目与登记命令
- fix(authorize): 写入关着时别再丢一句英文墙，直接把开写入那条命令递过去（0.7.28 真装首跑撞到）
- fix(check): 授权关着时改成给已出的项目行补 authorize（不与 #62 抢同一段）
- fix(check): 写入还关着时先递 authorize，不递跑不动的 project
- Merge remote-tracking branch 'origin/main' into docs/demo-and-threshold-numbers
- Merge remote-tracking branch 'origin/main' into docs/demo-and-threshold-numbers
- docs: demo-store 说明与 CONTRIBUTING 的查重线跟到 0.20，并让测试跑说明引用的句子

PyPI: `pipx install intent-memory` · 外部测试位置: https://github.com/leongaooo/intent-memory/issues/40
