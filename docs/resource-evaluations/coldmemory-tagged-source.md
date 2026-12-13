# ColdMemory v0.7.2 source qualification

Reviewed 2026-12-13. Decision: **3/5, selective mention** beside Basic Memory in Memory Systems. The score is an editorial judgment, not a measured ranking or security rating. Suggestion #142 is maintainer-authored.

## Retained evidence

The [tagged plugin configuration](https://github.com/ColdStack-dev/coldstack/blob/v0.7.2/.mcp.json) selects a private unsigned store and exposes memory_ask. The [tagged README](https://github.com/ColdStack-dev/coldstack/blob/v0.7.2/memory/README.md#limitations) describes disk citations, keyed decisions and limits. [Server code](https://github.com/ColdStack-dev/coldstack/blob/v0.7.2/memory/coldmemory/mcp_server.py#L267-L325) puts matching non-public decisions before archive results and replaces repeated keys. [Reread logic](https://github.com/ColdStack-dev/coldstack/blob/v0.7.2/memory/coldmemory/verifier.py#L1679-L1717) refreshes changed or missing source citations.

The [security policy](https://github.com/ColdStack-dev/coldstack/blob/v0.7.2/SECURITY.md) and [threat model](https://github.com/ColdStack-dev/coldstack/blob/v0.7.2/memory/THREAT_MODEL.md) distinguish pattern-based redaction, process-local scopes and the disclosure of excerpts to a hosted model provider. Returned notes remain untrusted. Source deletion does not retract earlier prompts.

## Technical challenge and decision

A separate source review retained the file-citation and decision-ledger distinction but rejected universal live-citation, deletion and privacy guarantees. The tag contains inconsistent schema-token figures and a historically labelled threat-model heading, so no count or historical benchmark is promoted as a current result.

The source was read, not installed or executed. Plugin activation, all retrieval/deletion paths, benchmark results, provider retention and final-answer quality remain unverified. No superiority over Basic Memory is claimed.
