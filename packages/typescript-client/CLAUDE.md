# @electric-sql/client: agent guide

The TypeScript client of the Electric HTTP API: `ShapeStream`, `Shape`, the parsers and the
column mappers. `SPEC.md` describes the protocol state machine. Read it before you change
`src/client.ts` or `src/shape-stream-state.ts`.

## Tests

| Command                                         | Needs a server | What it runs                                               |
| ----------------------------------------------- | -------------- | ---------------------------------------------------------- |
| `pnpm exec vitest run -c vitest.unit.config.ts` | No             | Unit tests with mocked fetch                               |
| `pnpm exec vitest run -c vitest.pbt.config.ts`  | No             | Property-based tests                                       |
| `pnpm exec vitest run`                          | Yes            | All tests, also `client.test.ts` and `integration.test.ts` |
| `pnpm run typecheck`                            | No             | `tsc`, also the `*.test-d.ts` type tests                   |
| `pnpm run analyze:shape-stream`                 | No             | Static checks for retry loops in `ShapeStream`             |

The default config runs `test/support/global-setup.ts`. It needs the sync engine on
`http://localhost:3000` and the dev Postgres. Start them as the root `CLAUDE.md` says. Without
them, the run fails in the global setup, not in the tests.

## Rules

- A change to the retry, backoff or live-request logic needs a unit test in
  `test/stream.test.ts` or `test/shape-stream-state.test.ts`, and `analyze:shape-stream` must
  pass.
- The `skills/` folder ships in the npm package. Consumers load these skills. Keep them true to
  the code and point their `sources` at `docs/sync/...`.
- Run `pnpm build` before you test a package that depends on the client (`react-hooks`,
  `experimental`, `y-electric`).
