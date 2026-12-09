# Electric (Innotrafik fork)

Real-time sync for Postgres.

This repository is a fork of [electric-sql/electric](https://github.com/electric-sql/electric)
(now `neondatabase/electric`). Innotrafik maintains it for its own use of the sync service and
the TypeScript client. The fork contains only the open source sync engine and its clients. It
does not contain Electric Cloud, Electric Agents, Durable Streams, the website or the examples.

We give no support promises. Issues and pull requests are welcome, but we review them only as
far as they fit our use.

## What is Electric?

Electric is a read-path sync engine for Postgres. It reads the logical replication stream of
Postgres and serves filtered subsets of tables ("shapes") to clients over an
[HTTP API](./docs/sync/api/http.md). Writes go through your own API to Postgres. Electric then
streams the changes back to the clients.

## Packages

| Package                                                        | Name                         | What it is                                         |
| -------------------------------------------------------------- | ---------------------------- | -------------------------------------------------- |
| [`packages/sync-service`](./packages/sync-service)             | `@core/sync-service`         | The sync engine (Elixir). Ships as a Docker image. |
| [`packages/electric-telemetry`](./packages/electric-telemetry) | `@core/electric-telemetry`   | Telemetry library that the sync engine uses.       |
| [`packages/typescript-client`](./packages/typescript-client)   | `@electric-sql/client`       | The TypeScript client (`ShapeStream`, `Shape`).    |
| [`packages/react-hooks`](./packages/react-hooks)               | `@electric-sql/react`        | React hooks (`useShape`).                          |
| [`packages/experimental`](./packages/experimental)             | `@electric-sql/experimental` | Experimental client helpers.                       |
| [`packages/y-electric`](./packages/y-electric)                 | `@electric-sql/y-electric`   | Yjs provider.                                      |
| [`packages/elixir-client`](./packages/elixir-client)           | `electric_client` (Hex)      | The Elixir client. The sync engine tests use it.   |

The packages still use the upstream npm and Hex names. We do not publish them from this fork yet.

## Documentation

The documentation of the sync engine and the clients is in [`docs/sync`](./docs/sync):

- [Installation](./docs/sync/guides/installation.md) and [deployment](./docs/sync/guides/deployment.md)
- [Shapes](./docs/sync/guides/shapes.md), [auth](./docs/sync/guides/auth.md) and [security](./docs/sync/guides/security.md)
- [Troubleshooting](./docs/sync/guides/troubleshooting.md)
- [HTTP API](./docs/sync/api/http.md) and the [OpenAPI spec](./docs/sync/api/electric-api.yaml)
- [Configuration](./docs/sync/api/config.md)
- [TypeScript client](./docs/sync/api/clients/typescript.md) and [Elixir client](./docs/sync/api/clients/elixir.md)

The pages come from the upstream VitePress site. Some of them still contain VitePress markup
and links to pages that this fork does not have.

## Run Electric locally

Use the [`docker-compose.yaml`](./docs/sync/docker-compose.yaml) in `docs/sync`:

```sh
docker compose -f docs/sync/docker-compose.yaml up
curl -i 'http://localhost:3000/v1/shape?table=foo&offset=-1'
```

## Development

The tool versions are in [`.tool-versions`](./.tool-versions). Install them with
[mise](https://mise.jdx.dev) or asdf:

```sh
mise install
pnpm install
```

Start the dev Postgres (port 54321) and run the sync engine tests:

```sh
cd packages/sync-service
mix deps.get
mix start_dev
mix test
```

The TypeScript integration tests need a running sync engine on port 3000:

```sh
# Terminal 1
cd packages/sync-service
set -a; source .env.dev; set +a
mix run --no-halt

# Terminal 2
cd packages/typescript-client
pnpm exec vitest run
```

The full-stack integration tests use [Lux](https://github.com/hawk/lux). Prepare them once,
then run them:

```sh
(cd packages/sync-service && MIX_TARGET=application mix deps.get)
cd integration-tests
make lux
./run.sh
```

On macOS, a GNU `ar` on `PATH` (for example from Homebrew binutils) breaks the build of the
`pg_query_ex` dependency. Build it with the Apple tools:

```sh
AR=/usr/bin/ar RANLIB=/usr/bin/ranlib mix deps.compile pg_query_ex --force
```

### Phoenix LiveDashboard

Set `ELECTRIC_LIVE_DASHBOARD_PORT` to start a LiveDashboard for the running system. The
dashboard has no authentication. Do not expose its port outside a private network.

## License

Apache License 2.0. See [LICENSE](./LICENSE). "Electric" and "ElectricSQL" are names of the
upstream project. This fork is not an official ElectricSQL distribution.
