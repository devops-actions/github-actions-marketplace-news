---
title: KODA Security Review
date: 2026-12-31 17:43:44 +00:00
tags:
  - jhny-kor
  - GitHub Actions
draft: false
repo: https://github.com/jhny-kor/KODA-MCP
marketplace: https://github.com/marketplace/actions/koda-security-review
version: v0.4.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The KODA Security MCP GitHub Action automates the review of code locally, compares changes, and generates security reports from an MCP client. It solves problems related to code reviews by providing a local tool that can be used in a terminal or pull request. The action offers key capabilities such as checking paths and limits, looking up criteria for security guidance, reviewing complete text files, comparing changed files, and generating security reports.
---


Version updated for **https://github.com/jhny-kor/KODA-MCP** to version **v0.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/koda-security-review) to find the latest changes.

## Action Summary

The KODA Security MCP GitHub Action automates the review of code locally, compares changes, and generates security reports from an MCP client. It solves problems related to code reviews by providing a local tool that can be used in a terminal or pull request. The action offers key capabilities such as checking paths and limits, looking up criteria for security guidance, reviewing complete text files, comparing changed files, and generating security reports.

## What's Changed

KODA now works with local MCP clients, Git and pull requests alongside the authenticated Open WebUI service.

[한국어 설치 안내](https://github.com/jhny-kor/KODA-MCP/blob/main/README.ko.md) · [Interactive sample](https://jhny-kor.github.io/KODA-MCP/) · [GitHub Marketplace](https://github.com/marketplace/actions/koda-security-review) · [Client settings](https://github.com/jhny-kor/KODA-MCP/tree/main/examples)

**PyPI update.** [`0.4.0.post1`](https://pypi.org/project/koda-mcp-security/0.4.0.post1/) corrects the package description and links. Both commands still report engine `0.4.0`. Existing installations need no upgrade. The GitHub Action, GHCR image and all seven release assets remain at `0.4.0`.

### Quick start

With [uv](https://docs.astral.sh/uv/getting-started/installation/), run this in a project you own. KODA runs locally without an API key or model.

```sh
uvx --from koda-mcp-security==0.4.0.post1 koda scan .
```

For MCP clients, use the stdio command below. The server waits for input. Add `--root /absolute/path/to/project` only for a trusted client that needs access to that project.

```sh
uvx koda-mcp-security@0.4.0.post1
```

You can also install both commands in a Python 3.10+ virtual environment with `python -m pip install koda-mcp-security==0.4.0.post1`. [PyPI files](https://pypi.org/project/koda-mcp-security/0.4.0.post1/#files) · [Publishing run](https://github.com/jhny-kor/KODA-MCP/actions/runs/52634108805)

The CLI can generate Markdown, HTML, JSON and SARIF. The [GitHub Action](https://github.com/jhny-kor/KODA-MCP/blob/v0.4.0/examples/github-actions/koda.yml) defaults to advisory mode. Copy the installation snippet from [KODA Security Review on GitHub Marketplace](https://github.com/marketplace/actions/koda-security-review).

### Docker

The [public container](https://github.com/jhny-kor/KODA-MCP/pkgs/container/koda-mcp) supports Linux amd64 and arm64. Run the first command for the local MCP server. On macOS or Linux, run the second from the project you want to review. It mounts only that folder, read-only.

```sh
docker run --rm -i --network none --read-only --tmpfs /tmp ghcr.io/jhny-kor/koda-mcp:0.4.0
docker run --rm --network none --read-only --tmpfs /tmp \
  --user "$(id -u):$(id -g)" -v "$PWD:/workspace:ro" \
  --entrypoint koda ghcr.io/jhny-kor/koda-mcp:0.4.0 scan .
```

Both builds passed anonymous pulls, an MCP client check and a CLI scan of a synthetic fixture. The [published image index](https://github.com/jhny-kor/KODA-MCP/actions/runs/52584045637) has digest `sha256:5825a771f4b00afe560d0f80d7843f990a4417f457ee673deb88809db9c8f1d7`.

### GitHub release downloads

| Use | File |
| --- | --- |
| Python 3.10+ | `koda_mcp_security-0.4.0-py3-none-any.whl` or the Python source distribution |
| Local MCP in Docker | `koda-mcp-stdio-0.4.0-linux-amd64.tar.gz` or `koda-mcp-stdio-0.4.0-linux-arm64.tar.gz` |
| 폐쇄망 Open WebUI | `koda-mcp-security-0.4.0-linux-amd64.tar.gz`와 같은 이름의 `.sha256`을 반입하세요. [설치 절차](https://github.com/jhny-kor/KODA-MCP/blob/main/docs/AIRGAP-QUICKSTART.ko.md) |

폐쇄망 번들은 최초 배포본을 유지합니다. 반입 전 [최신 설치 절차](https://github.com/jhny-kor/KODA-MCP/blob/main/docs/AIRGAP-QUICKSTART.ko.md)와 [운영 안내서](https://github.com/jhny-kor/KODA-MCP/blob/main/deploy/README-airgap.ko.md)도 함께 저장하세요.

Check these downloads against `SHA256SUMS`. Use the hashes on PyPI for Python files downloaded from PyPI. The post-release has different distribution metadata.

To load the local stdio image on Apple Silicon, run the commands below. Replace both instances of `arm64` with `amd64` on x86-64.

```sh
docker load -i koda-mcp-stdio-0.4.0-linux-arm64.tar.gz
docker run --rm -i --network none --read-only --tmpfs /tmp koda-mcp-local:0.4.0-arm64
```

### Verification

GitHub CI passed on Python 3.10 and 3.12. Both PyPI files matched the publishing artifacts byte for byte. All 28 runtime files, entry points and dependencies match PyPI `0.4.0`. A fresh installation verified CLI scans, Git comparisons and discovery of five stdio tools, or six with `--root`.

The Linux amd64 offline bundle passed its isolated runtime check, including six tool calls by name and the rejection of shared credentials for attachments. In a separate isolated Open WebUI 0.14.3 slim instance, the native connector discovered six tools and the MCP client retrieved and reviewed a synthetic ZIP using a test session. Model-driven tool choice and individual enterprise installations remain environment-specific.

