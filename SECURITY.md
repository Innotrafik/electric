# Security Policy

## Report a vulnerability

Report a vulnerability in this fork through
[GitHub private vulnerability reporting](https://github.com/Innotrafik/electric/security/advisories/new).
Do not open a public issue.

If the vulnerability is also in upstream Electric, report it to upstream too:
<https://github.com/neondatabase/electric/security/advisories/new>.

Include:

- a description of the vulnerability and its effect
- the steps to reproduce it, or a proof of concept
- the affected versions or commits

We fix vulnerabilities on a best-effort basis. We give no response time promise.

## Scope

In scope:

- the sync engine (`packages/sync-service`)
- the client libraries (`packages/typescript-client`, `packages/react-hooks`,
  `packages/elixir-client`, `packages/y-electric`)

Out of scope:

- experimental features (`packages/experimental` and features behind feature flags)
- third-party dependencies (report these to their projects)
