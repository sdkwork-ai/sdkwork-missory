# missory database module

Authoritative PostgreSQL module for sdkwork-missory (`databaseRole: authoritative-server`).
Baseline DDL: `ddl/baseline/postgres/0001_missory_baseline.sql` (baseline-plus-migrations);
`migrations/postgres/` is reserved for post-GA changes. Table prefix: `missory_`.

Lifecycle commands run through the sdkwork-database CLI (root `pnpm db:*` scripts).
Runtime store: `sdkwork-communication-missory-repository-sqlx` implementing the
`sdkwork-missory-spi` ports.

## Initialization state

This module is in **initialization state** for greenfield deployments:

1. **Baseline** — `database/ddl/baseline/{engine}/0001_missory_baseline.sql` contains the full DDL snapshot.
2. **Migrations** - `database/migrations/{engine}/` carries 1 ordered incremental migration(s); the committed baseline plus these migrations replay to the current contract.
3. **Drift** — run `pnpm db:drift:check` before release.

## Commands

```bash
pnpm run db:validate
pnpm run db:materialize:contract
pnpm run db:plan
pnpm run db:init
pnpm run db:migrate
pnpm run db:seed
pnpm run db:status
pnpm run db:drift:check
```
