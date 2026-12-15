# ClickHouse Loom v1.4.2 source qualification

Reviewed 2026-12-16. Proposed decision: **3/5, short mention** in Team-native tools (§4.6) of Memory Systems, for the maintainer to confirm. The score is an editorial proposal, not a measured ranking or security rating. The contributor works at ClickHouse, which maintains the project.

## Retained evidence

- [Namespaces and sharing](https://github.com/ClickHouse/loom/blob/v1.4.2/docs/features/namespaces-and-sharing.md): every read is scoped to an org and namespace, and every grant names one.
- [Tokens and grants](https://github.com/ClickHouse/loom/blob/v1.4.2/docs/guides/tokens-and-grants.md): every call carries one JWT that fixes the caller, the org, the readable namespaces and the roles; signed-in people can create delegated service-account tokens.
- [Memory linked to code](https://github.com/ClickHouse/loom/blob/v1.4.2/docs/use-cases/memory-linked-to-code.md): memories that name definitions or files in an indexed repository are linked to them; each link reads `fresh`, `moved`, `changed`, `unresolved` or `missing` per indexed commit, and reads report changed or missing code.
- [Telemetry](https://github.com/ClickHouse/loom/blob/v1.4.2/docs/features/observability/telemetry.md#self-hosted-adoption): adoption telemetry is enabled by default, reports contact email domains without full addresses, and is turned off with `LOOM_ADOPTION_TELEMETRY_ENABLED=false` on every replica.
- [README](https://github.com/ClickHouse/loom/blob/v1.4.2/README.md): the installer writes a Docker Compose setup to `~/.loom`.

## Limits

The source and documentation were read at the v1.4.2 tag, not installed or executed. Link-state accuracy across real refactors, retrieval quality, benchmark results and multi-tenant isolation under load remain unverified. No star count or benchmark figure is promoted, and no superiority over the other team-native tools is claimed.
