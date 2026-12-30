---
title: Contrôle site FR
date: 2026-12-30 17:10:21 +00:00
tags:
  - Justok16
  - GitHub Actions
draft: false
repo: https://github.com/Justok16/controle-site-fr
marketplace: https://github.com/marketplace/actions/controle-site-fr
version: v0.16.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  
  `controle-site-fr` is a free and open-source tool that checks French websites for common quality issues such as broken links, incomplete legal statements, missing alt text, search engine optimization (SEO), accessibility, typography, and more. It can be used online, via the command line, in GitHub Actions, or through an AI assistant like Claude. The tool is designed to help artisans, merchants, and associations create simple, quality French websites with every detail visible.
---


Version updated for **https://github.com/Justok16/controle-site-fr** to version **v0.16.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/controle-site-fr) to find the latest changes.

## Action Summary

**Summary:**

`controle-site-fr` is a free and open-source tool that checks French websites for common quality issues such as broken links, incomplete legal statements, missing alt text, search engine optimization (SEO), accessibility, typography, and more. It can be used online, via the command line, in GitHub Actions, or through an AI assistant like Claude. The tool is designed to help artisans, merchants, and associations create simple, quality French websites with every detail visible.

## What's Changed

- `legal/numero-absent` : un SIRET écrit sans le mot « SIRET » est reconnu. Un SIREN donné seulement dans le numéro de TVA devient un simple conseil, au lieu de « aucun numéro ». Trouvé en relisant 783 vraies pages de mentions légales ; [l’étude](https://controle-site.dig16.fr/etude-sites-artisans) est corrigée en conséquence.
- **Nouvelle page** [Vérifier ses mentions légales](https://controle-site.dig16.fr/verifier-mentions-legales) : ce qui y est, ce qui manque, et l’entreprise cherchée dans l’annuaire de l’État. Un numéro qui n’est que celui de l’hébergeur est signalé.
- Version en ligne : un lien « Mentions légales » qui mène à un autre site, ou à une page qui n’en est pas une, n’est plus jugé à tort. Le rapport le dit.
- Version en ligne et serveur pour assistants IA : un guide ou un générateur de mentions légales n’est plus pris pour les mentions légales du site. Trouvé en relisant notre propre site.
- Site : la page des contrôles a un sommaire par famille, qui suit la recherche. Sur téléphone, l’adresse à donner à un assistant IA n’est plus coupée.
- L’action est sur [GitHub Marketplace](https://github.com/marketplace/actions/controle-site-fr). Les exemples citent une version précise au lieu de `main`.
- Rapport Markdown : un texte qui contient `\|` ne décale plus les colonnes du tableau.


