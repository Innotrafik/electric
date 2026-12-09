# Contributing

This fork exists for Innotrafik's use of the Electric sync engine and clients. See the
[README](./README.md) for the scope.

## Bugs

1. Search the open issues of this repository first.
2. Open an issue with the versions, the shape definition and a reproduction. A failing test or a
   small script is the best reproduction.

If the bug is also in upstream, put the link to the upstream issue in your issue.

## Pull requests

1. Make a branch from `main`.
2. Add a test that fails without your change.
3. Run the tests of each package that you changed (see the README).
4. Add a changeset (`pnpm exec changeset`) when you change a published package.
5. Open the pull request against `Innotrafik/electric`, not against upstream.

You keep the copyright of your contribution. By contributing, you license it under the Apache
License 2.0, as section 5 of the [LICENSE](./LICENSE) says.

## Conduct

See the [Code of Conduct](./CODE_OF_CONDUCT.md).
