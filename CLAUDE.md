# Electric (Innotrafik fork): agent guide

## What this repository is

A fork of the Electric sync engine (`neondatabase/electric`, formerly `electric-sql/electric`).
Upstream stopped merging after 2026-10-06. Innotrafik maintains this fork for one consumer: the
Innotrafik monorepo (Platform sync proxy and the portal). Judge each change by its effect on
that use. The README has the package list and the setup steps.

The fork contains only the sync engine and its clients. Do not add Electric Cloud, Agents,
Durable Streams, website or example code back.

## Packages

| Path                          | Language | Notes                                                     |
| ----------------------------- | -------- | --------------------------------------------------------- |
| `packages/sync-service`       | Elixir   | The engine. Read `packages/sync-service/CLAUDE.md` first. |
| `packages/electric-telemetry` | Elixir   | The Dockerfile copies it as a named build context.        |
| `packages/elixir-client`      | Elixir   | The sync-service tests depend on it (`only: :test`).      |
| `packages/typescript-client`  | TS       | Read `packages/typescript-client/CLAUDE.md` first.        |
| `packages/react-hooks`        | TS       | Thin layer over the client.                               |
| `packages/experimental`       | TS       |                                                           |
| `packages/y-electric`         | TS       |                                                           |
| `integration-tests`           | Lux      | Slow full-stack tests. See its README.                    |
| `docs/sync`                   | Markdown | User docs and the OpenAPI spec (`api/electric-api.yaml`). |

## Commands

- Install the tools: `mise install`. Install the JS dependencies: `pnpm install` (root).
- Run Elixir commands from the package folder. If the tools are not on `PATH`, use
  `mise exec -- mix …`.
- Dev Postgres: `mix start_dev` in `packages/sync-service` (port 54321).
- Run the engine for the TS tests: in `packages/sync-service`,
  `set -a; source .env.dev; set +a; mix run --no-halt` (port 3000).
- Build all TS packages: `pnpm -r --filter './packages/**' build`.
- Integration tests (Lux): run `make lux` once in `integration-tests`, and
  `MIX_TARGET=application mix deps.get` once in `packages/sync-service`. Then run
  `./run.sh` or `./run.sh tests/<name>.lux` in `integration-tests`. `run.sh` uses `/bin/dash`
  on macOS, because the readline line wrapping of bash breaks the command matches.
- Format before you commit: `mix format` (Elixir) and `pnpm format` (TS). The pre-commit hook
  runs `lint-staged`.

## Rules

- Open pull requests against `Innotrafik/electric`. Never against upstream. `gh` uses the fork
  as its default repository.
- A bug fix needs a test that fails without the fix.
- When you port an upstream pull request, name it in the commit message (`upstream #1234`).
- Add a changeset for a change to a published package.
- Keep wire-protocol changes compatible with `@electric-sql/client` 1.5.x. The consumer pins it.
- `changesets_release.yml` runs only by hand. The packages still have the upstream npm and Hex
  names, so do not publish them.
- The monorepo gets the client from a GitHub release asset. Run `client_release.yml` by hand with
  a version such as `1.5.28-innotrafik.1`. The monorepo then points its pnpm override at the
  asset URL.
- Pushes to `main` that change the server publish `ghcr.io/innotrafik/electric/server:canary`
  and `:sha-<short sha>`. The monorepo pins the image by digest in `.railway/railway.ts`.
- `.claude/commands/pr-review.md` is for the `claude-code-review.yml` CI workflow. It reads files
  that only that workflow prepares.

## macOS build quirk

A GNU `ar` on `PATH` breaks the `pg_query_ex` NIF ("64-bit mach-o not 8-byte aligned"). Fix:

```sh
rm -f deps/pg_query_ex/c_src/libpg_query/libpg_query.a
AR=/usr/bin/ar RANLIB=/usr/bin/ranlib mix deps.compile pg_query_ex --force
```
