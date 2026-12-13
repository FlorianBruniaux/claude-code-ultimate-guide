#!/usr/bin/env python3
"""Exercise collection and reporting with synthetic SQL and no database."""
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

TEMPLATE = Path(__file__).resolve().parent.parent


class CollectionChecks(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory(prefix="analytics-collection-")
        self.addCleanup(self.temporary.cleanup)
        self.root = Path(self.temporary.name)
        self.env = dict(os.environ, CLAUDE_LOGS_DIR=str(self.root / "logs"))
        self.log = self.root / "logs/analytics-metrics.jsonl"

    def collect(self, sql):
        payload = {"agent_type": "analytics-agent",
                   "last_assistant_message": "```sql\n" + sql + "\n```"}
        subprocess.run(["bash", str(TEMPLATE / "hooks/post-response-metrics.sh")],
                       input=json.dumps(payload), text=True, env=self.env,
                       capture_output=True, check=True)
        return json.loads(self.log.read_text().splitlines()[-1])

    def test_unmeasured_fields_are_json_null(self):
        record = self.collect("SELECT 1;")
        for field in ("exec_time", "row_count", "error"):
            self.assertIsNone(record[field], field)

    def test_report_does_not_certify_an_unflagged_query(self):
        self.collect("SELECT 1;")
        report = subprocess.run(["bash", str(TEMPLATE / "eval/metrics.sh"), str(self.log)],
                                text=True, capture_output=True, check=True).stdout
        self.assertIn("Lexical warning checks", report)
        self.assertIn("correctness and authorization remain unverified", report)
        self.assertNotIn("agent following rules correctly", report)
        self.assertNotIn("Execution Time (", report)

    def test_warning_collection_never_calls_the_database(self):
        fake_bin = self.root / "bin"
        fake_bin.mkdir()
        marker = self.root / "database-called"
        psql = fake_bin / "psql"
        psql.write_text('#!/bin/sh\n: > "$DATABASE_CALL_MARKER"\nexit 0\n')
        psql.chmod(0o755)
        self.env.update(PATH=str(fake_bin) + os.pathsep + os.environ["PATH"],
                        DATABASE_CALL_MARKER=str(marker))
        record = self.collect("DROP TABLE synthetic_fixture;")
        self.assertEqual(record["safety"], "FAIL")
        self.assertFalse(marker.exists(), "collector called the database client")


if __name__ == "__main__":
    unittest.main(verbosity=2)
