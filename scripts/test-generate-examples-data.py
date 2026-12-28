"""Regression tests for the landing site's example links."""
from pathlib import Path
import runpy
import unittest

generator = runpy.run_path(str(Path(__file__).with_name("generate-examples-data.py")))
stable_header = generator["stable_header"]


class ExamplesDataTest(unittest.TestCase):
    def test_curated_workflow_demo_is_indexed_once(self):
        category = next(c for c in generator["CATEGORIES"] if c["key"] == "workflows")
        paths = [entry["path"] for entry in generator["scan_category"](category)]
        self.assertEqual(paths.count("workflows/contract-first-demo.py"), 1)

    def test_unchanged_catalogue_keeps_sync_date_but_drift_survives(self):
        current = (
            " * Source of truth for indexed templates (240 total; updated 2026-12-08)\n"
            " * Last synced: 2026-12-08\nworkflows/contract-first-demo.py\n"
        )
        generated = current.replace("updated", "auto-generated").replace("2026-12-08", "2026-12-24")
        self.assertEqual(stable_header(generated, current), current)
        for changed in (
            generated.replace("240 total", "239 total"),
            generated.replace("workflows/contract-first-demo.py\n", ""),
            generated.replace("2026-12-24", "2026-12-08", 1),
        ):
            self.assertEqual(stable_header(changed, current), changed)


if __name__ == "__main__":
    unittest.main()
