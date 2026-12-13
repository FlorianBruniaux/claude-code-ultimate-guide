---
title: "Database Branch Setup with Worktrees"
description: "Guide for isolated feature development using database branches with Neon or PlanetScale"
tags: [workflow, git, devops]
---

# Database branch setup with worktrees

Complete guide for isolated feature development with database branches.

**Source**: Inspired by [Neon database branching](https://neon.com/docs/introduction/branching) and [PlanetScale branching workflows](https://planetscale.com/docs/concepts/branching).

---

## TL;DR (90% use case)

**Using Neon:**
```bash
/git-worktree feature/auth
cd .worktrees/feature-auth
neonctl branches create --name feature-auth --parent main
# Create a separate disposable shadow branch, then complete the guarded
# Prisma 7 setup below before the first migration. A copied .env is insufficient.
pnpm exec prisma migrate dev --config prisma.branch.config.ts
```

Done. Skip to [workflow examples](#workflow-examples).

---

## Provider setup

### Neon (recommended)

**Install CLI:**
```bash
npm install -g neonctl
neonctl auth
```

**Create branch:**
```bash
neonctl branches create --name <branch-name> --parent main
```

**Get connection string:**
```bash
neonctl connection-string --branch <branch-name>
```

**Update .env in worktree:**
```bash
echo "DATABASE_URL=<connection-string>" > .worktrees/<branch>/.env
```

**Delete when done:**
```bash
neonctl branches delete <branch-name>
```

**Strengths:**
- Instant branch creation (~1s)
- True copy-on-write (efficient storage)
- Resetting a disposable branch leaves its parent unchanged, but can discard data written only to that branch
- Excellent CLI

**Limitations:**
- Connection pooling configuration needed

---

### PlanetScale

**Install CLI:**
```bash
brew install pscale
pscale auth login
```

**Create branch:**
```bash
pscale branch create <database-name> <branch-name>
```

**Connect (spawns local proxy):**
```bash
pscale connect <database-name> <branch-name> --port 3309
```

**Update .env to use localhost:3309:**
```bash
echo "DATABASE_URL=mysql://root@127.0.0.1:3309/<database-name>" > .worktrees/<branch>/.env
```

**Delete when done:**
```bash
pscale branch delete <database-name> <branch-name>
```

**Strengths:**
- Git-like workflow for schema
- Built-in schema diff
- Safe deploy requests

**Limitations:**
- Different connection string per branch
- Requires `pscale connect` for local dev

---

### Local Postgres (schema-based)

For projects without cloud DB:

**Create schema:**
```bash
psql $DATABASE_URL -c "CREATE SCHEMA <schema-name>;"
```

**Update .env to use schema:**
```bash
DATABASE_URL="postgresql://user:pass@localhost:5432/db?schema=<schema-name>"
```

**Run migrations in schema:**

For Prisma 7, complete the [guarded target setup](#prisma-7-verify-disposable-migration-targets) first. Check this schema and a separate disposable shadow target in that configuration before deploying.
```bash
pnpm exec prisma migrate deploy --config prisma.branch.config.ts
```

**Cleanup:**
```bash
psql $DATABASE_URL -c "DROP SCHEMA <schema-name> CASCADE;"
```

**Strengths:**
- Free
- Full control

**Limitations:**
- Manual setup
- No automatic copy-on-write

---

## When to use database branches

### Decision tree

```
Does feature touch database schema?
├─ No → Use shared database, skip branch creation
└─ Yes → Create database branch
    ├─ Using Neon/PlanetScale? → Use native branching
    ├─ Using local Postgres? → Create dedicated schema
    └─ Other provider? → Consider Docker or shared DB with caution
```

### Scenario table

| Scenario | Use DB Branch? | Rationale |
|----------|---------------|-----------|
| Adding database migrations | ✅ Yes | Isolate schema changes |
| Refactoring data model | ✅ Yes | Safe to experiment |
| Performance testing | ✅ Yes | Dedicated resources |
| Bug fix (no schema change) | ❌ No | Shared DB is fine |
| Feature with schema changes | ✅ Yes | Avoid conflicts |
| Hotfix (urgent) | ❌ No | Speed over isolation |

---

## Prisma 7: verify disposable migration targets

The PostgreSQL migration examples below target **Prisma 7**. Use two disposable databases in an approved non-production project: one for migrations/reset and a distinct one for Prisma's shadow database. Confirm their identities and allowed data in the provider console before continuing. A Git worktree does not change a database connection.

From the worktree root, make a dedicated `prisma.branch.config.ts` using the configuration below. Keep the project's schema and migrations paths if they differ. This config reads explicit process variables and deliberately does not load the application's `.env` or use its `DATABASE_URL`; Prisma 7 does not load `.env` automatically. See [Prisma 7 environment variables](https://www.prisma.io/docs/guides/upgrade-prisma-orm/v7#environment-variables).

In a Bash terminal dedicated to this worktree, enter the URLs without putting credentials in shell history. Obtain the expected identities independently from the approved branch records, not by deriving them from a potentially stale URL. Each target has the form `host:port/database?schema=name`, for example `127.0.0.1:5432/feature_roles?schema=public`.

```bash
read -rs -p "Disposable migration database URL (hidden): " PRISMA_BRANCH_URL
printf '\n'
read -r -p "Checked migration target (host:port/database?schema=name): " PRISMA_BRANCH_TARGET
read -rs -p "Disposable shadow database URL (hidden): " PRISMA_SHADOW_URL
printf '\n'
read -r -p "Checked shadow target (host:port/database?schema=name): " PRISMA_SHADOW_TARGET
export PRISMA_BRANCH_URL PRISMA_BRANCH_TARGET PRISMA_SHADOW_URL PRISMA_SHADOW_TARGET
```

```typescript
import { defineConfig, env } from "prisma/config";

function checkedTarget(prefix: string) {
  const url = env(`${prefix}_URL`);
  const parsed = new URL(url);
  if (!["postgresql:", "postgres:"].includes(parsed.protocol)) {
    throw new Error(`${prefix}: PostgreSQL branch URL required`);
  }
  const id = `${parsed.hostname}:${parsed.port || "5432"}${parsed.pathname}?schema=${parsed.searchParams.get("schema") || "public"}`;
  if (id !== env(`${prefix}_TARGET`)) {
    throw new Error(`${prefix}: target mismatch; check the disposable branch`);
  }
  console.error(`${prefix} target: ${id}`); // No username, password or other URL parameters.
  return { url, id };
}

const branch = checkedTarget("PRISMA_BRANCH");
const shadow = checkedTarget("PRISMA_SHADOW");
if (branch.id === shadow.id) {
  throw new Error("Branch and shadow must be distinct disposable targets");
}

export default defineConfig({
  schema: "prisma/schema.prisma",
  migrations: { path: "prisma/migrations" },
  datasource: { url: branch.url, shadowDatabaseUrl: shadow.url },
});
```

Before the first mutation in **each** worktree, run this preflight with the same explicit config that all migration commands will use:

```bash
pnpm exec prisma migrate status --config prisma.branch.config.ts
```

The config reports only host, port, database and schema, never credentials or unrelated URL parameters. Check that the datasource header names the approved disposable target. An empty database without a migration history may make `migrate status` exit nonzero; a missing variable, target mismatch or identical shadow target must be corrected before any mutation. The guard catches stale URLs, not a mistake where both the URL and expected identity were selected from the wrong provider branch.

`migrate reset` destroys the selected target's rows and reapplies migrations. Confirm only for the disposable target after preflight. Prisma 7 removed `--skip-seed` and does not seed automatically; run `prisma db seed --config prisma.branch.config.ts` explicitly only if your project defines a seed command. Prisma 6 has different seeding behavior, so do not apply this v7 recipe unchanged. Prisma may also refuse an AI-invoked reset until the user explicitly consents to that destructive command. Preserve that gate and stop for consent instead of treating a general implementation request as reset approval. [Prisma 7 seeding changes](https://www.prisma.io/docs/guides/upgrade-prisma-orm/v7#seeding-changes).

---

## Workflow examples

### Example 1: Schema migration feature

The example parent `development` must already be an approved non-production branch. Replace it with your approved parent, not an assumed production `main`.

```bash
# 1. Create worktree
/git-worktree feature/add-user-roles
cd .worktrees/feature-add-user-roles

# 2. Create disposable migration and shadow branches
neonctl branches create --name feature-add-user-roles --parent development
neonctl branches create --name feature-add-user-roles-shadow --parent development

# 3. Complete the guarded Prisma 7 setup above in this worktree.
# Set and check BOTH branch and shadow identities before the first mutation.
pnpm exec prisma migrate status --config prisma.branch.config.ts

# 4. Edit the schema for each step, then create its migration.
pnpm exec prisma migrate dev --config prisma.branch.config.ts --name step1_add_role_column
pnpm exec prisma migrate dev --config prisma.branch.config.ts --name step2_migrate_existing_users
pnpm exec prisma migrate dev --config prisma.branch.config.ts --name step3_add_constraints

# 5. Reset ONLY the verified disposable branch, then verify the sequence.
# Read the interactive confirmation; all rows in that target will be deleted.
pnpm exec prisma migrate reset --config prisma.branch.config.ts
pnpm exec prisma migrate deploy --config prisma.branch.config.ts
# Prisma 7 does not generate the client automatically.
pnpm exec prisma generate --config prisma.branch.config.ts
# Configure the app/test datasource separately; the CLI config does not retarget it.
export DATABASE_URL="$PRISMA_BRANCH_URL"
# Also check any application-specific datasource overrides before database-using tests.
pnpm test

# 6. Review and merge the application changes if the checks pass.
# Production deployment is a separate procedure, never this reset command.
```

---

### Example 2: Data model experimentation

```bash
# Try different schemas without commitment
/git-worktree experiment/normalize-addresses
cd .worktrees/experiment-normalize-addresses

# Create DB branch
neonctl branches create --name experiment-normalize-addresses --parent main

# Completely remodel data
# Test with real-ish data
# Compare performance

# If better → merge
# If worse → delete branch (no cleanup needed)
```

---

### Example 3: Parallel feature development

```bash
# Terminal 1
/git-worktree feature/payments
cd .worktrees/feature-payments
neonctl branches create --name feature-payments --parent main
# DATABASE_URL → feature-payments branch

# Terminal 2
/git-worktree feature/subscriptions
cd .worktrees/feature-subscriptions
neonctl branches create --name feature-subscriptions --parent main
# DATABASE_URL → feature-subscriptions branch

# Both can modify schema independently
# No conflicts until merge
```

---

## Checklist

### Before starting work in worktree with DB changes:
- [ ] `.worktreeinclude` contains `.env`
- [ ] Database branch created (if provider supports it)
- [ ] Application `.env` is separate from the guarded migration config
- [ ] Disposable migration and shadow targets independently checked before any mutation
- [ ] Connection and exact target checked (`pnpm exec prisma migrate status --config prisma.branch.config.ts`), with the empty-history caveat above
- [ ] Migrations applied (`pnpm exec prisma migrate dev --config prisma.branch.config.ts`)

### After PR merge:
- [ ] Git worktree removed
- [ ] Database branch deleted
- [ ] No orphaned connections

---

## Troubleshooting

### Issue: "Database not found" in worktree
**Fix:** Check the application environment separately. For the migration examples, set both `PRISMA_BRANCH_*` and `PRISMA_SHADOW_*` variables and rerun the explicit-config preflight.

### Issue: Migrations affect main database
**Fix:** Stop mutations. Recheck the independently approved migration/shadow identities and use `--config prisma.branch.config.ts`; a copied application `DATABASE_URL` does not select these guarded targets.

### Issue: Can't create Neon branch - "not authenticated"
**Fix:** Run `neonctl auth` to log in

### Issue: PlanetScale branch exists but can't connect
**Fix:** Use `pscale connect` proxy, don't connect directly

### Issue: "Branch already exists"
```bash
# List existing branches
neonctl branches list

# Delete if stale
neonctl branches delete <branch-name> --force
```

### Issue: Migration failed
```bash
# Provider reset is destructive and does not use the Prisma config guard.
# Verify the disposable branch and approved non-production parent separately.
neonctl branches reset <branch-name> --parent development

# Re-apply migrations
pnpm exec prisma migrate deploy --config prisma.branch.config.ts
```

---

## Security notes

⚠️ **Remember:**
- Database branches do not protect credentials copied into local files; ignore `.env` and other private environment files
- Add `.env` to `.worktreeinclude` so credentials are copied
- Never commit `DATABASE_URL` with real credentials
- Use different credentials per environment

✅ **Best Practice:**
```bash
# .worktreeinclude
.env
.env.local
.env.development

# Each worktree gets copy of credentials
# A copied file can still point to the old DB. Set migration and shadow targets separately.
```

---

## Advanced patterns

### Pattern: Progressive schema migration

```bash
# 1. Create a new worktree AND new disposable migration/shadow branches.
/git-worktree migration/split-user-table
cd .worktrees/migration-split-user-table
neonctl branches create --name migration-split-user-table --parent development
neonctl branches create --name migration-split-user-table-shadow --parent development

# 2. Repeat the guarded Prisma 7 setup in THIS worktree.
# Check the approved non-production parent and both fresh target identities.
pnpm exec prisma migrate status --config prisma.branch.config.ts

# 3. Edit the schema between steps, then create the migrations.
pnpm exec prisma migrate dev --config prisma.branch.config.ts --name step1_add_new_columns
pnpm exec prisma migrate dev --config prisma.branch.config.ts --name step2_migrate_data
pnpm exec prisma migrate dev --config prisma.branch.config.ts --name step3_drop_old_columns

# 4. Reset only this verified disposable target, never a shared/main database.
pnpm exec prisma migrate reset --config prisma.branch.config.ts
pnpm exec prisma migrate deploy --config prisma.branch.config.ts

# 5. Review and merge if the checks pass. Production deployment is separate.
```

### Pattern: Performance benchmarking

```bash
# Create worktree with isolated DB
/git-worktree perf/optimize-queries
cd .worktrees/perf-optimize-queries

# DB branch lets you:
# - Add indexes without affecting dev
# - Run load tests safely
# - Compare before/after metrics

# Merge proven optimizations only
```

---

**Related guides:**
- [Git Worktree skill](../skills/git-worktree/SKILL.md)
- [Neon Branching Docs](https://neon.com/docs/introduction/branching)
- [PlanetScale Branching](https://planetscale.com/docs/concepts/branching)
