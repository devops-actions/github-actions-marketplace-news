---
title: sms-e2e-verify
date: 2026-12-29 10:06:59 +00:00
tags:
  - spacehubglobal
  - GitHub Actions
draft: false
repo: https://github.com/spacehubglobal/sms-e2e-verify
marketplace: https://github.com/marketplace/actions/sms-e2e-verify
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action verifies the SMS verification flow of a user's application using a temporary number from Numerovirtual.net. It sends an SMS to test the OTP verification process and provides options to wait for, cancel, or check the balance of the order.
---


Version updated for **https://github.com/spacehubglobal/sms-e2e-verify** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sms-e2e-verify) to find the latest changes.

## Action Summary

This GitHub Action verifies the SMS verification flow of a user's application using a temporary number from Numerovirtual.net. It sends an SMS to test the OTP verification process and provides options to wait for, cancel, or check the balance of the order.

## What's Changed

Primeira versão do **sms-e2e-verify**: teste o fluxo de verificação por SMS (OTP) da sua aplicação no GitHub Actions.

### Recursos
- Comandos `request`, `wait`, `cancel` e `balance`
- Limite de preço com `max-price`
- Cancelamento automático de pedidos ainda aguardando SMS ao final do job
- Mascaramento da chave de API, do telefone e do código nos logs
- Sem dependências externas

### Requisitos
- Conta e chave de API do Número Virtual, com saldo
- Um `service-id` que receba o SMS da sua aplicação

### Uso
`uses: spacehubglobal/sms-e2e-verify@v1`

Documentação: [Português](README.md) | [English](README.en.md)

> **Aviso:** projeto independente. Não representamos o [numerovirtual.net](https://numerovirtual.net); é o provedor de números virtuais que escolhemos. Use apenas para testar aplicações suas ou autorizadas.

---

### English
First release of **sms-e2e-verify**: test your app's SMS OTP verification flow in GitHub Actions. It includes a price limit, automatic cancellation of pending orders, log masking and no external dependencies. You need a funded Número Virtual API key and a service ID that receives your app's SMS.

This is an independent project. We do not represent numerovirtual.net. Only test apps you own or are authorized to test.
