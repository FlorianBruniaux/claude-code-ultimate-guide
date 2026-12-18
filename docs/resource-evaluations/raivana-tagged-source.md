# Raivana v0.3.1 source qualification

Reviewed 2026-12-18. Decision: **3/5, selective mention** in Security Hardening §1.1, after the MCP vetting workflow. The score is an editorial judgment, not a measured ranking or security rating. This suggestion is authored by the Raivana maintainer.

## Retained evidence

The [tagged README](https://github.com/michaelcgood/raivana/blob/v0.3.1/README.md) describes the scan: it reads MCP client config files, groups the servers that load into one session, and reports a finding when that session has private data, untrusted input and egress. The [config collector](https://github.com/michaelcgood/raivana/blob/v0.3.1/src/raivana/nhi/collectors/mcp.py) reads user-level and project files for Claude Code, Claude Desktop, Cursor, VS Code, Copilot CLI and Windsurf; files named on the command line are read whatever their name. The [SARIF writer](https://github.com/michaelcgood/raivana/blob/v0.3.1/src/raivana/sarif.py) defines five rules: manifest-confirmed trifecta (critical), heuristic trifecta (high), plaintext secret in a config (high, value not reported), remote server over `http://` (medium) and unpinned package (low). The [composite action](https://github.com/michaelcgood/raivana/blob/v0.3.1/action.yml) runs the scan with `uvx`, uploads the SARIF file and applies `fail-on`.

On this guide's `examples/config/mcp.json`, the scan reports one finding: the Playwright server alone holds all three legs (logged-in page reads, navigation to outside content, navigation and form fills as egress). The other six servers produce no finding.

## Technical challenge and decision

The guide text keeps the concept first and the tool second, and states the limits: no tool-poisoning, malware or rug-pull detection; name-based classification for servers without a manifest; standard file names only in a directory scan. The action example is pinned to the v0.3.1 commit, consistent with §1.1's pinning advice.

The scan was run on the tagged source. Detection coverage across arbitrary third-party servers, false-positive rates and the optional runtime hook (`raivana hook export`) were not evaluated for this mention. No superiority over other MCP scanners is claimed.
