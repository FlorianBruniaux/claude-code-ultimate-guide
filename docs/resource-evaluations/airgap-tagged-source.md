# airgap v0.3.2 source qualification

Reviewed 2026-12-13. Decision: **3/5, selective cloud-section entry**, without a quick-pick recommendation. The score is editorial judgment, not measured isolation or security quality. Suggestion #143 is maintainer-authored.

## Scope and evidence

The [reviewed release](https://github.com/dhruvil-codes/airgap/tree/9ef0df825bfdba7274d06b71f5358797b01fff7a) declares version 0.3.2. Its [setup contract](https://github.com/dhruvil-codes/airgap/blob/9ef0df825bfdba7274d06b71f5358797b01fff7a/docs/setup.md) adds an allow rule for all airgap MCP tools and PreToolUse/PostToolUse hooks by default, while preserving the permission mode. Command matching does not enforce that every execution is remote.

The [security model](https://github.com/dhruvil-codes/airgap/blob/9ef0df825bfdba7274d06b71f5358797b01fff7a/docs/security-model.md) separates unchanged snapshot uploads from returned-log redaction. [PR verifier code](https://github.com/dhruvil-codes/airgap/blob/9ef0df825bfdba7274d06b71f5358797b01fff7a/src/tools/pr.rs#L320-L352) requires GMI MaaS classification, unlike the optional classifier in standalone scans. Generic sandbox execution does not automatically use the verifier's scan/audit sequence.

## Technical challenge

A separate source challenge rejected the README's implication that every execution passes four gates. It also kept secret redaction, snapshot transport and classifier transport distinct. The reviewed AgentBox/E2B create requests specify no egress policy; that is source evidence, not a test of provider defaults, account settings or network enforcement. Scanners, manifests, tests and exit codes do not establish that a PR is safe.

No installation, hook activation, project execution or cloud job was performed. Provider isolation, egress, retention and client integration remain unverified. The maintainer's [validation record](https://github.com/dhruvil-codes/airgap/blob/9ef0df825bfdba7274d06b71f5358797b01fff7a/docs/validation.md) reports a GMI patch-verification limitation. No price, benchmark or blanket security guarantee is retained.
