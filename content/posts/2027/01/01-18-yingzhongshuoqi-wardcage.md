---
title: WardCage Scan
date: 2027-01-01 18:59:40 +00:00
tags:
  - yingzhongshuoqi
  - GitHub Actions
draft: false
repo: https://github.com/yingzhongshuoqi/wardcage
marketplace: https://github.com/marketplace/actions/wardcage-scan
version: v0.6.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  WardCage is a local zero-trust security gateway and configuration auditing tool that prevents AI Coding Agent tool tainting, path traversal, key leakage, and cross-tool data leaks. It offers 8 client families' read-only inspections with SARIF support, reversible incremental access (`setup`/`rollback`/`unwrap`), RFC 8785 JCS tool pinning, three-level tainted lattice and neutral fencing, local and headless terminal HITL approval, and a pure Go static binary.
---


Version updated for **https://github.com/yingzhongshuoqi/wardcage** to version **v0.6.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/wardcage-scan) to find the latest changes.

## Action Summary

WardCage is a local zero-trust security gateway and configuration auditing tool that prevents AI Coding Agent tool tainting, path traversal, key leakage, and cross-tool data leaks. It offers 8 client families' read-only inspections with SARIF support, reversible incremental access (`setup`/`rollback`/`unwrap`), RFC 8785 JCS tool pinning, three-level tainted lattice and neutral fencing, local and headless terminal HITL approval, and a pure Go static binary.

## What's Changed

## Changelog
* 2230d5f60976ea5c9970b2a3718e3d12c84576b2 ci(release): 接入 npm OIDC 自动发布、WinGet 条件提 PR 与一键版本号同步脚本
* a4c0d311b20bb580b13413182abbaf7714993f05 ci: Windows CI 使用 -p 1 串行包测试以避免跨包命名管道冲突
* 8ebbfac94be4c5a23795ba588bc6d93d7a87a8b6 feat(cli): 新增 status/config/logs/hitl/taint/policy/completion 子命令与全局标志解析
* 2ed9d07d24ed23970f0984ab87e817ac4297ad03 feat(config,ipc): 支持 extends 配置继承、细粒度策略选项及热重载与控制面 IPC 契约
* 4ca5a68e85122519a6dc79cc767de3e83d6053b0 feat(daemon): 支持配置热重载与事件广播、IPC 审计/污点/HITL 审批及注释保留策略收敛
* ba3e88c035680308ddcf57ef2877a0646c216fc5 feat(oobe,initgen): 支持 managed.yaml 增量合并、无损 JSONC Hook 注入与远程 HTTP 按需包装
* c81aeb5e046da9b9ac1159d98c9af2f0c94a96d5 feat(policy): 优化代码与补丁字段零误报分类、污点 HITL 降级与 Bearer 高熵密钥脱敏
* 402d0cda7eb8ccf706bd79fe85aaf7ed3a2d8af4 feat(protocol): 新增结构化拒绝元数据、SSRF 细粒度放行与初始化前拦截提示
* a368d6718e6109cbd2f65847eb1a16a4d68a19ae feat(proxy): 支持 MCP 分页/订阅/补全/Roots、SSE 长流与热重载及结构化拒绝审计
* 13f5d373ecc5c0000700370ded4d41fc9d1aa172 feat(scanner): 补齐 C1/多语言/URL 凭据检测、资源 Level 1 漂移、分页命名空间与远程包装
* d75bfc37bc992b65e148b9946e2f391acc6e33a8 feat(store,observability): 扩展审计原因字段并兼容旧版 15 列库迁移，新增 HITL 告警事件
* 80b08b29bc93768bcf3e4290eaeb290f46fb65e3 fix(ipc,daemon): 兼容 Windows 命名管道 Accept 前早断连接并加固 serveIPC 与测试就绪探测
* c2d413e374555bbf981a9414c0b183c912ca7fdc fix(ipc,test): 改用 PIPE_REJECT_REMOTE_CLIENTS 兼容 Windows SSH 会话并注入 SSRF 单测确定性 DNS
* 9ae31507955a8eec4add53a4c1f2e4607fc4f057 fix(sandbox): 分离隔离 HOME 与状态目录、Windows 默认中完整性及 Docker 非 root 用户映射
* 0ab6e7fdb83dea88ecc98fb3896ca0b9a23e836c fix(test): 隔离各包测试状态目录以消除 Windows 默认命名管道跨包并发撞管
* ddbb61b7ed1babccb209341505538727f531425a fix(test,scripts): 兼容 Windows CRLF 换行符的版本号正则匹配
* aebb656ae5319de7c7bcc1449d8906982db2f1e9 fix(testutil): 删除并发目录前先原子重命名以消除 Linux ATK-06-V3 测试 ENOTEMPTY 竞态
* fa631cad50aa87bab6cf4474d7bd7156f162b6c6 release: v0.6.0


