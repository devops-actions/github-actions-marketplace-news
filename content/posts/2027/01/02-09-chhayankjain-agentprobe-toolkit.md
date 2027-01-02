---
title: "AgentProbe Toolkit failure sweep"
date: 2027-01-02 09:48:13 +00:00
tags:
  - "chhayankjain"
  - GitHub Actions
draft: false
repo: "https://github.com/chhayankjain/agentprobe-toolkit"
marketplace: "https://github.com/marketplace/actions/agentprobe-toolkit-failure-sweep"
version: "v1.12.0"
dependentsNumber: "2"
actionType: "Composite"
actionSummary: "AgentProbe Toolkit automates the testing of Python agents by simulating various failures such as errors, timeouts, and runaway loops. It helps identify issues that agents might not be able to handle in real-world scenarios offline through pytest. The tool is designed to find potential problems before they affect users and can be easily integrated into CI pipelines."
---


Version updated for **https://github.com/chhayankjain/agentprobe-toolkit** to version **v1.12.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentprobe-toolkit-failure-sweep) to find the latest changes.

## Action Summary

AgentProbe Toolkit automates the testing of Python agents by simulating various failures such as errors, timeouts, and runaway loops. It helps identify issues that agents might not be able to handle in real-world scenarios offline through pytest. The tool is designed to find potential problems before they affect users and can be easily integrated into CI pipelines.

## What's Changed

**AgentProbe Toolkit 1.12.0: sweep your agent from the command line.** One command runs your app through the standard failures, offline and with dummy keys. No test code needed:

```bash
pip install "agentprobe-toolkit>=1.12.0"
agentprobe sweep my_app:chat "Where is my order?" --tools-from my_app:TOOLS
```

`agentprobe init` with the same arguments writes a pytest test and a read-only GitHub Actions workflow, so the sweep stays in CI. A LangChain or LangGraph app installs `agentprobe-toolkit[langchain]`.

**`sweep()` is now stable.** Its options, report fields, scenario kinds and causes follow the [API stability policy](https://github.com/chhayankjain/agentprobe-toolkit/blob/main/docs/stability.md).

**Also new**
- **Anthropic SDK and OpenAI Responses API.** Apps that call `client.messages` or `client.responses` directly can be swept, sync, async or streaming. Your installed SDK builds every reply, and nothing is sent.
- **Agents that stream.** Generators, async generators, server-sent events and LangGraph streams are read to the end and checked like any other answer.
- **Three more failures checked by default.** The model writes a line next to a tool call and then says nothing; it returns nothing for a second question; the token limit cuts a tool call in half.
- **Conversations a provider would refuse.** Every scenario now fails when the app keeps a tool call without its result, which OpenAI and Anthropic reject on the user's next message.
- **MCP tools** used through `langchain-mcp-adapters` fail the way a real server does, including a lost connection.
- **Clearer reports.** The second line says which tools a fault actually ran on, so a pass that didn't cover a failing tool can't read as green.
- **Empty replies inside a response.** An app that returns `{"answer": "", "status": "empty"}` now fails instead of passing.
- **More precise checks.** Test one model request or one repeated tool call with `request=`, `before_call=` and `occurrence=`.

> **Upgrading:** a default sweep runs three more scenarios (four for tools from an MCP server), and every scenario also checks that each tool call has a result. So `report.assert_ok()` can fail on an app that passed with 1.11. The GitHub Action runs both branches with the same version, so these don't fail a pull request by themselves, and `compare` lists them separately from regressions. If you keep folders of reports from 1.11, make them again with 1.12: sweeps with options such as `timeout=` can't be matched across the two versions.
>
> To add the new scenarios later, name the ones you run now with `include=`. The tool-call check still applies. In the GitHub Action, the pull request that adds `include=` counts the sweep as new, so failures your base branch already has block it once.
>
> Requests to the OpenAI Responses API and the Anthropic SDK, which a sweep refused before, are now answered: scenarios that were not tested for that reason run, and can fail.
>
> A `BenchmarkConfig.failure_config` that differs from the agent's injector now raises `ValueError`.
>
> Everything else is in the [changelog](https://github.com/chhayankjain/agentprobe-toolkit/blob/main/CHANGELOG.md).

Thanks to @Boulea7, @kapilrc, @Song-d-s, @ankitgoelcmu and @Nitjsefnie for their contributions.

## What's Changed
* Save the reports 1.11.0 writes by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/278
* Check delivery on a specific scripted model request by @Boulea7 in https://github.com/chhayankjain/agentprobe-toolkit/pull/246
* Check what the model received before a tool call and select repeated calls by @Boulea7 in https://github.com/chhayankjain/agentprobe-toolkit/pull/280
* docs(sweep): note that text-formatted tool calls aren't swept (#283) by @Song-d-s in https://github.com/chhayankjain/agentprobe-toolkit/pull/289
* CodeRabbit review settings by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/279
* Bump softprops/action-gh-release from 3.0.6 to 3.1.0 in the github-actions group by @dependabot[bot] in https://github.com/chhayankjain/agentprobe-toolkit/pull/290
* Answer extraction from more agent outputs, flaky timing tests, Marketplace-ready Action description by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/281
* Introduce the AgentProbe Toolkit homepage and Lens branding by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/296
* Action description: with a valid PR baseline, fail only on new failures by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/302
* agentprobe sweep: sweep an app from the command line, offline, in its own process by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/300
* CI: cancel superseded PR runs, three Python versions on PRs into main by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/303
* Delivery checks count a reused call ID from when the call came back; batch test can't fail on timing by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/294
* Scripted tool calls with text, and a sweep scenario for narration followed by an empty reply by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/295
* Sweep tools whose schema has a field the app removes before the call by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/297
* Sweep and probe agents that stream their answer, with strict parsing by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/298
* Sweep report: say on the first screen how many tools a fault ran on by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/299
* agentprobe sweep and init: --extra-tool-args by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/306
* Sweep: false results found sweeping 30 real agent apps before 1.12 by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/307
* fix(sweep): raise clear TypeError when calling agentprobe.sweep module by @kapilrc in https://github.com/chhayankjain/agentprobe-toolkit/pull/291
* agentprobe sweep and init: the rest of sweep()'s options, a subprocess guard, clearer messages by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/308
* Add four pytest cases for refund retries after a timeout by @ankitgoelcmu in https://github.com/chhayankjain/agentprobe-toolkit/pull/309
* README: show total downloads by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/310
* fix(init): reject test and workflow paths pointing to one file by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/313
* fix(init): preserve timeout precision in generated commands by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/314
* fix(metrics): export completed benchmark trials and recorded tool counts by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/312
* fix(compare): distinguish sweep settings when matching saved reports by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/311
* feat(sweep): fail MCP tools the way a real server does by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/315
* fix(sweep): saved reports, compare and the command line by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/321
* fix(sweep): block requests to a proxy the app names on loopback by @Nitjsefnie in https://github.com/chhayankjain/agentprobe-toolkit/pull/318
* fix(sweep): write a report to an open file instead of replacing it by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/328
* fix(probe): calls between runs, and streamed answers with several choices by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/322
* feat(sweep): an empty reply to a second question must not repeat the first answer by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/316
* fix(benchmark): fault labels, result file names and injector arguments by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/323
* feat(sweep): a tool call cut off at the token limit, and stand-ins that keep a tool's data by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/317
* feat(sweep): apps that call the Anthropic SDK or the OpenAI Responses API by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/320
* feat(sweep): empty replies in response objects, tool calls without results, and a stable sweep() by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/324
* fix(sweep): app crashes reported as refused arguments, and leftover text hiding an empty reply by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/329
* Release 1.12.0 by @chhayankjain in https://github.com/chhayankjain/agentprobe-toolkit/pull/330

## New Contributors
* @Song-d-s made their first contribution in https://github.com/chhayankjain/agentprobe-toolkit/pull/289
* @kapilrc made their first contribution in https://github.com/chhayankjain/agentprobe-toolkit/pull/291
* @ankitgoelcmu made their first contribution in https://github.com/chhayankjain/agentprobe-toolkit/pull/309
* @Nitjsefnie made their first contribution in https://github.com/chhayankjain/agentprobe-toolkit/pull/318

**Full Changelog**: https://github.com/chhayankjain/agentprobe-toolkit/compare/v1.11.0...v1.12.0

