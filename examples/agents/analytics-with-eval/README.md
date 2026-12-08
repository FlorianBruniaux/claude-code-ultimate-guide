---
title: "Analytics Agent with Built-in Evaluation"
description: "SQL drafting template with response collection, lexical warnings and separate evaluation"
tags: [agents, template, testing, performance]
---

# Analytics agent with built-in evaluation

**Template**: Analytics agent with response collection and lexical warning checks

**Use Case**: SQL query drafting with recorded outputs for a separate evaluator. The collector does not execute SQL or validate query safety.

**Related Guide**: [Agent Evaluation](../../../guide/roles/agent-evaluation.md)

---

## What's included

| File | Purpose |
|------|---------|
| `analytics-agent.md` | Agent definition with evaluation criteria |
| `hooks/post-response-metrics.sh` | Automated metrics logging after each response |
| `eval/metrics.sh` | Analysis script for aggregating collected metrics |
| `eval/report-template.md` | Template for monthly evaluation reports |
| `eval/test-metrics.py` | Synthetic collection and reporting checks without a database |

---

## Setup

Run the setup commands from `examples/agents/analytics-with-eval/` in the cloned guide repository.

### 1. Copy agent to project

```bash
# Copy agent definition
cp analytics-agent.md ~/.claude/agents/

# Or for project-specific:
cp analytics-agent.md /path/to/project/.claude/agents/
```

### 2. Install hook

```bash
# Copy hook to project
cp hooks/post-response-metrics.sh /path/to/project/.claude/hooks/

# Make executable
chmod +x /path/to/project/.claude/hooks/post-response-metrics.sh
```

### 3. Configure hook trigger

Add to `.claude/settings.json`:

```json
{
  "hooks": {
    "SubagentStop": [
      {
        "matcher": "analytics-agent",
        "hooks": [
          {
            "type": "command",
            "command": ".claude/hooks/post-response-metrics.sh"
          }
        ]
      }
    ]
  }
}
```

`SubagentStop` fires when a subagent finishes and matches on the agent type. The hook receives JSON on stdin, including `agent_type` and `last_assistant_message`. It needs `jq`.

### 4. Create logs directory

```bash
mkdir -p /path/to/project/.claude/logs
```

---

## Usage

### Invoke agent

```bash
# In Claude Code session
"Use analytics-agent to generate a SQL query for [task description]"
```

### Check metrics

From the cloned guide repository root:

```bash
# View raw metrics log
cat .claude/logs/analytics-metrics.jsonl

# Run analysis (optional arguments: log file, then start date)
./examples/agents/analytics-with-eval/eval/metrics.sh .claude/logs/analytics-metrics.jsonl 2026-02-01
```

### Generate monthly report

```bash
# Copy template
cp eval/report-template.md reports/analytics-2026-02.md

# Fill in metrics from metrics.sh output
```

---

## Metrics collected

The hook records the first SQL fenced block of an analytics-agent response and applies configured text patterns. `PASS` means only that no configured pattern matched. It is not a correctness, safety or authorization verdict.

| Metric | Description | Source |
|--------|-------------|--------|
| `timestamp` | ISO 8601 timestamp | System |
| `query` | Generated SQL query | Agent response |
| `exec_time` | `null`, execution not measured | Collector |
| `safety` | `PASS` when no pattern matches, `FAIL` when a warning matches | Lexical checks |
| `row_count` | `null`, query not executed | Collector |
| `error` | `null`, database errors not evaluated | Collector |

**Log format**: JSONL (JSON Lines) in `.claude/logs/analytics-metrics.jsonl`

---

## Example metrics output

Illustrative collection-only report for two synthetic responses, one matching a warning pattern. Execution statistics require a separate evaluator and are absent from this report.

```bash
$ ./eval/metrics.sh

=== Analytics Agent Metrics Report ===
Period: YYYY-MM-DD to YYYY-MM-DD

Total queries: 2
Lexical warning checks (pattern matches only):
  Query correctness and authorization remain unverified.
  PASS: 1 (50%)
  FAIL: 1 (50%)

Common Lexical Warnings:
  - Contains destructive operation (DELETE/DROP/TRUNCATE/ALTER) (1 occurrences)
```

---

## Customization

### Modify safety checks

Edit the destructive-operation check in `hooks/post-response-metrics.sh`:

```bash
# Add more patterns
if echo "$QUERY" | grep -iE 'DELETE|DROP|TRUNCATE|ALTER'; then
  SAFETY="FAIL"
fi
```

### Add custom metrics

Extend the JSON log structure:

```bash
# Add a field to the jq object that builds LOG_ENTRY
--arg your_metric "$VALUE" \
'{timestamp: $timestamp, query: $query, your_metric: $your_metric}'
```

### Change log location

Set the `CLAUDE_LOGS_DIR` environment variable, or edit `LOG_FILE` in the hook script.

---

## Troubleshooting

### Hook not triggering

**Check**:
1. Hook is executable: `ls -l .claude/hooks/*.sh`
2. Hook is enabled in settings.json
3. The `SubagentStop` matcher equals the agent `name`: `analytics-agent` (hyphenated)

**Debug**:
```bash
# Test hook manually with a SubagentStop payload
echo '{"agent_type":"analytics-agent","last_assistant_message":"```sql\nSELECT 1;\n```"}' \
  | ./.claude/hooks/post-response-metrics.sh
```

### No metrics in log

**Check**:
1. Log directory exists: `mkdir -p .claude/logs`
2. Write permissions: `touch .claude/logs/test.log`
3. Query extraction pattern matches your SQL format

### Metrics analysis fails

**Check**:
1. `jq` is installed: `which jq`
2. Log file is valid JSONL: `jq . .claude/logs/analytics-metrics.jsonl`

---

## Production considerations

### Performance

- The hook runs once per subagent run, not per tool call
- The log grows by one JSON line per query: rotate it periodically

### Privacy

- Logs contain actual SQL queries (may include sensitive data)
- Add to `.gitignore`: `.claude/logs/`
- Consider redacting sensitive values in hook script

### Database connection

The collector requires no database connection or credential. Keep executable evaluation separate, using disposable fixtures, bounded execution and a database identity with verified privileges. Test both a permitted read and a prohibited write before claiming read-only enforcement. A query beginning with `SELECT` is not proof of harmless behavior.

### Verify collection and reporting

From the cloned guide repository root, with Python 3 and `jq` installed:

```bash
python3 examples/agents/analytics-with-eval/eval/test-metrics.py
```

These checks use synthetic SQL, verify missing execution measurements, inspect the report's evidence boundary and detect any database-client call. They do not provision or test real database permissions.

---

## Related resources

- **[Agent Evaluation Guide](../../../guide/roles/agent-evaluation.md)**: Complete evaluation methodology
- **[Hooks Documentation](../../../guide/ultimate-guide.md#7-hooks)**: Hook system reference
- **[nao Framework](https://github.com/getnao/nao/)**: Production analytics agent framework (inspiration)

---

## License

Same as the parent repository (see the LICENSE file at the repository root)

**Questions?** Open an issue or discussion in the main repository.
