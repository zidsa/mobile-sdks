# AGENTS.md

Rules for anyone, person or coding agent, who changes this repo.

## Rules

- Generated code lives in the `generated`/`Generated` folders. Change it only through `scripts/normalize_spec.py` or `scripts/generate.sh`, then regenerate.
- The storefront API (Vitrin) is the source of truth. A missing endpoint is a change to the API, not a workaround here.
- Zid stores no screens, and the SDK renders native blocks, never the store's Jinja theme.
- One package per package manager, each publishing from a `v<version>` tag.
- A change to a business or product rule needs a maintainer's approval before it ships.
- Every behaviour change carries a test in its package and passes that package's CI job.

## Read next

- When you regenerate clients, run a package's checks, or name a branch or commit, read [CONTRIBUTING.md](CONTRIBUTING.md).
- When you touch the store host, session, login, cart, checkout or the normalizer, read [docs/architecture.md](docs/architecture.md).
- When you touch the screen schema, a sample or a renderer, read [docs/screens.md](docs/screens.md).
- When you bump a version, publish, or touch `regenerate.yml` or `release.yml`, read [docs/release.md](docs/release.md).
- When you change an example app, read [examples/README.md](examples/README.md).
