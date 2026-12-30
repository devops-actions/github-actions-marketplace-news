---
title: AuthWarden Security Scanner
date: 2026-12-30 18:55:28 +00:00
tags:
  - manhnv-vnext
  - GitHub Actions
draft: false
repo: https://github.com/manhnv-vnext/authwarden
marketplace: https://github.com/marketplace/actions/authwarden-security-scanner
version: v1.22.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  AuthWarden is a static code analysis tool that helps identify API routes in your application that do not check who is calling them. It scans source code to list all routes and determines if each has an authentication check or not. This helps developers catch forgotten login checks, which are vulnerabilities in APIs leading to unauthorized access. The action works offline and does not require running your code, making it useful for security audits without disrupting the development environment.
---


Version updated for **https://github.com/manhnv-vnext/authwarden** to version **v1.22.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/authwarden-security-scanner) to find the latest changes.

## Action Summary

AuthWarden is a static code analysis tool that helps identify API routes in your application that do not check who is calling them. It scans source code to list all routes and determines if each has an authentication check or not. This helps developers catch forgotten login checks, which are vulnerabilities in APIs leading to unauthorized access. The action works offline and does not require running your code, making it useful for security audits without disrupting the development environment.

## What's Changed


Projects in these frameworks had no route inventory until now, so the first scan after the update can show new findings and fail a build that uses `--fail-on`.

### Added
- Route inventory and missing-auth findings for:
  - **NestJS**: controllers, and GraphQL resolvers of NestJS and TypeGraphQL. Guards on the method, the class, a composed decorator or the app; `@Public()` and role metadata.
  - **tRPC**: one route for each procedure, with the middleware it is built from.
  - **GraphQL**: Apollo Server, GraphQL Yoga, Mercurius, graphql-tools, graphql-js, Pothos and Nexus.
  - **SvelteKit**: `+server` files, form actions, `load` functions and the `handle` hook.
  - **Nuxt / Nitro**: `server/api`, `server/routes` and `server/middleware`.
  - **React Router / Remix**: actions, loaders and route middleware.
  - **TanStack Start**: server functions and server routes.
  - **Django Ninja**, and Django Ninja Extra controllers.
  - **Go**: net/http, Gin, Echo, Fiber, chi and gorilla/mux.
  - **Laravel** and **Lumen**.
  - **Ruby on Rails**.
- In all of them a guard is read and judged by what it does. A guard with a good name that lets everybody through does not make a route `protected`; one that cannot be read makes it `unknown`.
- `CONTRIBUTING.md` explains how to add a framework. Each one is a file of its own.

### Changed
- **Hono** and **Koa** have an engine of their own; they were read like Express. Middleware is followed through `app.route()`, `basePath()`, `router.routes()` and path patterns, also across files.
- A Next.js file that only serves a tRPC router is `unknown` with a pointer to its procedures, which are listed one by one, and no finding of its own.
- When the routes of a framework cannot be read because the engine fails, the scan goes on and the report has a warning that they are missing.

- AuthWarden has a new logo: an A drawn as a gate, whose crossbar is the check on the caller. The HTML report shows it. `docs/brand.md` says how to use it, and `npm run brand` draws all its files.
- The README is shorter and starts with the routes. How each framework is read moved to `docs/how-routes-are-judged.md`. The comparison now has OWASP Noir in it, and no longer says that no other tool checks MCP configuration.

### Fixed
- JavaScript and TypeScript: false alarms.
  - A key that is looked up by the credential of the request and refused when there is none (`if (!key) throw new HttpError(401)`) is a check.
  - Helpers are found through the package names of a monorepo, SvelteKit's `$lib`, Nuxt's `~~`, `#server` and `#shared`, and `await import('./auth.server')`.
  - A helper that returns the caller or throws at its end is a check.


