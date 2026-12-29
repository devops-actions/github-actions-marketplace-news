---
title: AgentLeak privacy gate
date: 2026-12-29 00:33:00 +00:00
tags:
  - yagobski
  - GitHub Actions
draft: false
repo: https://github.com/yagobski/agentleak
marketplace: https://github.com/marketplace/actions/agentleak-privacy-gate
version: v0.38.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  AgentLeak is an open-source tool designed to detect and score privacy leaks from LLM agents and multi-agent systems. It inspects various execution channels including tool calls, responses, shared memory, inter-agent messages, logs, generated files, user input, and the final answer to determine if personal data or secrets are inadvertently exposed. The tool provides a deterministic scoring mechanism to help organizations assess and mitigate privacy risks in their agent-based systems.
---


Version updated for **https://github.com/yagobski/agentleak** to version **v0.38.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentleak-privacy-gate) to find the latest changes.

## Action Summary

AgentLeak is an open-source tool designed to detect and score privacy leaks from LLM agents and multi-agent systems. It inspects various execution channels including tool calls, responses, shared memory, inter-agent messages, logs, generated files, user input, and the final answer to determine if personal data or secrets are inadvertently exposed. The tool provides a deterministic scoring mechanism to help organizations assess and mitigate privacy risks in their agent-based systems.

## What's Changed

## What's Changed
* Manage PII workers and monitor resources in the admin console by @yagobski in https://github.com/yagobski/agentleak/pull/186
* fix(import): MultiEdit text and tool-call arguments (#180, #185) by @yagobski in https://github.com/yagobski/agentleak/pull/187
* fix(import): read tool-call arguments like the same arguments in a trace by @gvdnikhil in https://github.com/yagobski/agentleak/pull/185
* fix(import): read only the new text of a MultiEdit in a claude_code transcript by @nabeelbaghoor in https://github.com/yagobski/agentleak/pull/180
* fix(integrations): read tool-call arguments as values in the LangChain, Pydantic AI and Swarm adapters by @gvdnikhil in https://github.com/yagobski/agentleak/pull/189
* fix(detectors): do not report pip as a performance review (#181 on current main) by @yagobski in https://github.com/yagobski/agentleak/pull/191
* fix(detectors): do not report `pip` as a performance review by @ppcvote in https://github.com/yagobski/agentleak/pull/181
* fix(engines): free the loading slot when a cancelled worker is already gone by @yagobski in https://github.com/yagobski/agentleak/pull/190
* Release AgentLeak 0.38.0 with LangSmith support and integration fixes by @yagobski in https://github.com/yagobski/agentleak/pull/194
* feat(detectors): add Pinecone, Tavily and E2B API key rules by @lidabin52-lgtm in https://github.com/yagobski/agentleak/pull/147
* feat(detectors): add secret rules for Pinecone, Tavily, Firecrawl and E2B keys by @Torch4084 in https://github.com/yagobski/agentleak/pull/148
* feat(eval): measure detection quality in German by @Krshs90 in https://github.com/yagobski/agentleak/pull/174
* fix(regex-safety): inspect atomic groups for nested repeats by @Sachin-dev001 in https://github.com/yagobski/agentleak/pull/182
* fix(detectors): say when the LLM judge read only the start of a text by @pcaarvalho in https://github.com/yagobski/agentleak/pull/188
* fix(detectors): join escaped surrogate pairs when decoding unicode escapes by @nabeelbaghoor in https://github.com/yagobski/agentleak/pull/192
* fix(otel): read a tool span's arguments when it also carries the tool's schema by @kabiirmathur in https://github.com/yagobski/agentleak/pull/193

## New Contributors
* @gvdnikhil made their first contribution in https://github.com/yagobski/agentleak/pull/185
* @ppcvote made their first contribution in https://github.com/yagobski/agentleak/pull/181
* @lidabin52-lgtm made their first contribution in https://github.com/yagobski/agentleak/pull/147
* @Sachin-dev001 made their first contribution in https://github.com/yagobski/agentleak/pull/182
* @kabiirmathur made their first contribution in https://github.com/yagobski/agentleak/pull/193

**Full Changelog**: https://github.com/yagobski/agentleak/compare/v0.37.1...v0.38.0
