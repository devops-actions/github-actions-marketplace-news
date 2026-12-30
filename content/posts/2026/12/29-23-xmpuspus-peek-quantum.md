---
title: peek-quantum
date: 2026-12-29 23:25:55 +00:00
tags:
  - xmpuspus
  - GitHub Actions
draft: false
repo: https://github.com/xmpuspus/peek-quantum
marketplace: https://github.com/marketplace/actions/peek-quantum
version: v0.5.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks if your application can support post-quantum key exchange and verifies if it accepts it. It tests command execution, container images, or SSH connections by checking their TLS messages. The action identifies if the server offers a quantum-safe encryption group and provides feedback on compatibility with modern cryptographic standards.
---


Version updated for **https://github.com/xmpuspus/peek-quantum** to version **v0.5.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/peek-quantum) to find the latest changes.

## Action Summary

This GitHub Action checks if your application can support post-quantum key exchange and verifies if it accepts it. It tests command execution, container images, or SSH connections by checking their TLS messages. The action identifies if the server offers a quantum-safe encryption group and provides feedback on compatibility with modern cryptographic standards.

## What's Changed

## What did the client offer?

[Run the pip example](https://github.com/xmpuspus/peek-quantum/tree/v0.5.2#reproduce-the-pip-test) in the Debian 12 and Debian 13 images for Python 3.12. Only the Debian 13 build offered post-quantum key exchange in our test.

- The CLI explains whether Peek recognized a post-quantum group in the client’s first message. The server still has to choose one.
- The [guide](https://github.com/xmpuspus/peek-quantum/tree/v0.5.2#what-a-quantum-computer-can-break) explains why classical key exchange puts recorded traffic at risk.
- The desktop bundle includes the same script and updated MCP messages.

[Check both downloads with Paste](https://github.com/xmpuspus/peek-quantum/blob/v0.5.2/docs/upgrade.md). Compare this Minisign 2 public key with a copy from an independent source you trust.

```
U0yKfrwBn602AS+kXn1eO0fKosHkf9QGPDAZt7W94TffqqKSbeC+uhKw
```

