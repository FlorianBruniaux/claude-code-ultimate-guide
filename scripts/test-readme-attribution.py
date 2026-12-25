"""Check the published paths, stable placement IDs and regeneration."""
from html import unescape
from pathlib import Path
import re
import runpy
import unittest
from urllib.parse import parse_qs, urlsplit

ROOT = Path(__file__).resolve().parents[1]
nav = runpy.run_path(str(ROOT / "scripts/sync-navigation.py"))


class ReadmeLinks(unittest.TestCase):
    def test_readme(self):
        manifest = nav["load_and_validate"]()
        self.assertTrue(all("utm_" not in item["site_path"]
                            for group in manifest["groups"] for item in group["items"]))
        text = (ROOT / "README.md").read_text(encoding="utf-8")
        self.assertEqual(text, nav["synchronized_readme"](text, nav["render_readme_table"](manifest)))
        # Preserve the eight original IDs for reports spanning the rollout.
        expected = {"badge-home": "/", "ecosystem-guide-portal": "/guide/"}
        for prefix in ("start", "nav"):
            expected[prefix + "-quick-start"] = "/guide/ultimate-guide/01-quick-start/"
            expected[prefix + "-guide-portal"] = "/guide/"
            expected[prefix + "-agent-harness"] = "/guide/agent-harness/"
        expected.update({
            "start-sitemap": "/sitemap/",
            "nav-learning-paths": "/learning/",
            "formats-learning-paths": "/learning/",
            "nav-ai-roles": "/roles/",
        })
        found = {}
        for raw in re.findall(r'(?:\]\(|href=")(https://cc\.bruniaux\.com/[^"\s)]*)', text):
            url = urlsplit(unescape(raw))
            if url.path in {"/downloads/", "/rss.xml"}:
                self.assertFalse(url.query, raw)
                continue
            query = parse_qs(url.query, keep_blank_values=True)
            self.assertIn("utm_content", query, raw)
            placement, = query.pop("utm_content")
            self.assertRegex(placement, r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
            self.assertEqual(query, {"utm_source": ["github.com"], "utm_medium": ["referral"],
                                     "utm_campaign": ["cc-guide-readme"]})
            self.assertNotIn(placement, found)
            found[placement] = url.path
        for placement, path in expected.items():
            self.assertEqual(found.get(placement), path, placement)
        self.assertEqual(
            {name: path for name, path in found.items() if name.startswith("nav-")},
            {"nav-" + item["id"]: item["site_path"]
             for group in manifest["groups"] for item in group["items"]
             if item["site_path"] not in {"/downloads/", "/rss.xml"}},
        )

    def test_keep_anchor_and_parameters(self):
        url = nav["readme_link"]("https://cc.bruniaux.com/guide/?lang=fr&utm_content=old#start", "nav-guide-portal")
        self.assertEqual(urlsplit(url).fragment, "start")
        self.assertEqual(parse_qs(urlsplit(url).query)["lang"], ["fr"])
        self.assertEqual(nav["readme_link"](url, "nav-guide-portal"), url)


if __name__ == "__main__":
    unittest.main()
