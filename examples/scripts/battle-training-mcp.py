#!/usr/bin/env python3
"""battle-training-mcp.py - Validate Claude Code HTTP MCP config and inspect battle.training.

Checks a Claude Code `.mcp.json` / `examples/mcp-configs/*.json` entry for
Streamable HTTP MCP compatibility and optionally runs a read-only MCP handshake
(`initialize` -> `notifications/initialized` -> `tools/list` -> `get_started`).
"""

from __future__ import annotations

import argparse
import json
import sys
import urllib.error
import urllib.request
from pathlib import Path
from typing import Any

DEFAULT_ENDPOINT = "https://api.battle.training/mcp"
MCP_PROTOCOL_VERSION = "2025-03-26"
READ_ONLY_TOOLS = frozenset({"get_started", "get_rules", "get_ladder", "list_ladders", "list_matches"})


def validate_mcp_config(config_path: Path, server_name: str = "battle-training") -> list[str]:
    """Validate that a Claude Code MCP JSON config defines an HTTP server entry."""
    errors: list[str] = []
    if not config_path.is_file():
        return [f"Config file not found: {config_path}"]
    try:
        data = json.loads(config_path.read_text(encoding="utf-8"))
    except (OSError, ValueError) as exc:
        return [f"Failed to parse JSON config {config_path}: {exc}"]

    servers = data.get("mcpServers") if isinstance(data, dict) else None
    if not isinstance(servers, dict):
        return ["Missing 'mcpServers' object in config"]
    entry = servers.get(server_name)
    if not isinstance(entry, dict):
        return [f"Missing server '{server_name}' in mcpServers"]

    if entry.get("type") != "http":
        errors.append(f"Expected type='http' for '{server_name}', got {entry.get('type')!r}")
    url = entry.get("url")
    if not isinstance(url, str) or not url.startswith(("https://", "http://")):
        errors.append(f"Expected valid http(s) url for '{server_name}', got {url!r}")
    return errors


def _parse_json_or_sse(raw: bytes, expected_id: int) -> dict[str, Any]:
    """Extract the matching JSON-RPC 2.0 response from JSON or SSE payload."""
    text = raw.decode("utf-8", "replace").removeprefix("\ufeff").strip()
    if not text:
        raise ValueError("Empty response body from MCP endpoint")

    candidates: list[Any] = []
    if text.startswith(("{", "[")):
        parsed = json.loads(text)
        candidates = parsed if isinstance(parsed, list) else [parsed]
    else:
        data_lines: list[str] = []
        for raw_line in text.splitlines():
            line = raw_line.rstrip("\r")
            if line == "":
                if data_lines:
                    payload = "\n".join(data_lines).strip()
                    data_lines = []
                    if payload and payload != "[DONE]":
                        item = json.loads(payload)
                        candidates.extend(item if isinstance(item, list) else [item])
            elif line.startswith("data:"):
                data_lines.append(line[5:].removeprefix(" "))
        if data_lines:
            payload = "\n".join(data_lines).strip()
            if payload and payload != "[DONE]":
                item = json.loads(payload)
                candidates.extend(item if isinstance(item, list) else [item])

    for item in candidates:
        if (
            isinstance(item, dict)
            and item.get("jsonrpc") == "2.0"
            and item.get("id") == expected_id
            and ("result" in item or "error" in item)
        ):
            return item
    raise ValueError(f"No JSON-RPC 2.0 response matching id={expected_id}")


class BattleTrainingMCPClient:
    """Minimal read-only Streamable HTTP MCP client using Python stdlib."""

    def __init__(self, endpoint: str = DEFAULT_ENDPOINT, timeout: float = 15.0) -> None:
        self.endpoint = endpoint
        self.timeout = timeout
        self.session_id: str | None = None
        self.protocol_version = MCP_PROTOCOL_VERSION
        self._next_id = 1

    def _post(self, payload: dict[str, Any], expect_response: bool = True) -> dict[str, Any] | None:
        headers = {
            "Content-Type": "application/json",
            "Accept": "application/json, text/event-stream",
            "MCP-Protocol-Version": self.protocol_version,
        }
        if self.session_id:
            headers["Mcp-Session-Id"] = self.session_id

        req = urllib.request.Request(
            self.endpoint,
            data=json.dumps(payload).encode("utf-8"),
            headers=headers,
            method="POST",
        )
        with urllib.request.urlopen(req, timeout=self.timeout) as resp:
            sid = resp.headers.get("Mcp-Session-Id") or resp.headers.get("mcp-session-id")
            if sid:
                self.session_id = sid
            if not expect_response:
                return None
            return _parse_json_or_sse(resp.read(), expected_id=payload["id"])

    def rpc(self, method: str, params: dict[str, Any] | None = None) -> dict[str, Any]:
        req_id = self._next_id
        self._next_id += 1
        res = self._post({"jsonrpc": "2.0", "id": req_id, "method": method, "params": params or {}})
        assert res is not None
        if "error" in res:
            raise RuntimeError(f"MCP error for {method}: {res['error']}")
        return res["result"]

    def initialize(self) -> dict[str, Any]:
        result = self.rpc(
            "initialize",
            {
                "protocolVersion": MCP_PROTOCOL_VERSION,
                "capabilities": {},
                "clientInfo": {"name": "claude-code-ultimate-guide-check", "version": "1.0.0"},
            },
        )
        negotiated = result.get("protocolVersion")
        if isinstance(negotiated, str) and negotiated:
            self.protocol_version = negotiated
        self._post({"jsonrpc": "2.0", "method": "notifications/initialized"}, expect_response=False)
        return result

    def list_tools(self) -> list[dict[str, Any]]:
        tools: list[dict[str, Any]] = []
        cursor: str | None = None
        seen_cursors: set[str] = set()
        for _ in range(20):
            params: dict[str, Any] = {"cursor": cursor} if cursor else {}
            res = self.rpc("tools/list", params)
            page_tools = res.get("tools")
            if not isinstance(page_tools, list):
                raise TypeError("tools/list response missing 'tools' list")
            tools.extend(page_tools)
            next_cursor = res.get("nextCursor")
            if not next_cursor:
                break
            if next_cursor in seen_cursors:
                raise RuntimeError(f"Pagination loop detected on cursor {next_cursor!r}")
            seen_cursors.add(next_cursor)
            cursor = next_cursor
        return tools

    def call_read_only(self, tool_name: str, arguments: dict[str, Any] | None = None) -> dict[str, Any]:
        if tool_name not in READ_ONLY_TOOLS:
            raise PermissionError(f"Tool {tool_name!r} is not in the read-only allowlist")
        return self.rpc("tools/call", {"name": tool_name, "arguments": arguments or {}})


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Inspect battle.training Streamable HTTP MCP server")
    parser.add_argument("--config", type=Path, help="Optional path to Claude Code MCP JSON config")
    parser.add_argument("--endpoint", default=DEFAULT_ENDPOINT, help="Streamable HTTP MCP endpoint")
    parser.add_argument("--live", action="store_true", help="Run live read-only MCP probe")
    parser.add_argument("--call", default="get_started", help="Read-only tool to invoke with --live")
    args = parser.parse_args(argv)

    summary: dict[str, Any] = {"endpoint": args.endpoint}
    if args.config:
        cfg_errors = validate_mcp_config(args.config)
        summary["config_valid"] = len(cfg_errors) == 0
        if cfg_errors:
            summary["config_errors"] = cfg_errors
            print(json.dumps(summary, indent=2))
            return 1

    if args.live:
        client = BattleTrainingMCPClient(endpoint=args.endpoint)
        try:
            init = client.initialize()
            tools = client.list_tools()
            tool_names = [t["name"] for t in tools if isinstance(t, dict) and isinstance(t.get("name"), str)]
            call_res = client.call_read_only(args.call)
        except (urllib.error.URLError, RuntimeError, TypeError, ValueError, PermissionError) as exc:
            summary["live_ok"] = False
            summary["error"] = str(exc)
            print(json.dumps(summary, indent=2))
            return 1

        summary["live_ok"] = True
        summary["serverInfo"] = init.get("serverInfo")
        summary["tool_count"] = len(tool_names)
        summary["tools"] = tool_names
        summary["sample_call"] = args.call
        summary["sample_has_content"] = bool(call_res.get("content"))

    print(json.dumps(summary, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
