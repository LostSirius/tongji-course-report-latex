"""Exercise the optional PDF checks without installing a TeX distribution."""

from pathlib import Path
import tempfile
import unittest

from tools.check_build import check


class BuildChecks(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.path = Path(tmp.name) / "course.report.tex"
        self.path.with_suffix(".pdf").write_bytes(b"%PDF-1.7\n")
        self.log = self.path.with_suffix(".log")
        self.log.write_text("", encoding="utf-8")

    def test_custom_report_needs_no_sample_files(self):
        self.log.write_text(r"Overfull \hbox (1.0pt too wide)", encoding="utf-8")
        self.assertEqual(list(check(self.path)), [])

    def test_missing_log_and_invalid_pdf(self):
        self.path.with_suffix(".pdf").write_bytes(b"")
        self.assertEqual(list(check(self.path)), ["PDF header missing"])
        self.log.unlink()
        with self.assertRaises(FileNotFoundError):
            list(check(self.path))

    def test_reports_problems_without_quoting_user_content(self):
        self.log.write_text(r"""Missing character: author name
LaTeX Warning: There were undefined references.
LaTeX Warning: Citation 'private-key' on page 1 undefined
Overfull \hbox (1.1pt too wide) in paragraph
Overfull \vbox (9.425pt too high) has occurred while \output is active
./main.tex:42: LaTeX Error: something went wrong
""", encoding="utf-8")
        self.assertEqual(list(check(self.path)), [
            "missing glyph", "unresolved references", "unresolved citations",
            "TeX error in log", "layout overflow of 1.1pt (log line 4)",
            "layout overflow of 9.425pt (log line 5)",
        ])

    def test_example_checks_front_matter_and_bibliography(self):
        aux = self.path.with_suffix(".aux")
        text = r"""\gdef\@abspage@last{10}
\gdef\lastpage@lastpage{7}
\@writefile{toc}{\contentsline {section}{Intro}{1}{section.1}}
"""
        aux.write_text(text, encoding="utf-8")
        bbl = self.path.with_suffix(".bbl")
        bbl.write_text(r"\entry{source}{book}{}", encoding="utf-8")
        self.assertEqual(list(check(self.path, example=True)), [])
        aux.write_text(text.replace("{10}", "{11}"), encoding="utf-8")
        self.assertIn("expected a cover", next(check(self.path, example=True)))
        aux.write_text(text.replace("{1}{section.1}", "{2}{section.1}"), encoding="utf-8")
        bbl.write_text("", encoding="utf-8")
        self.assertEqual(list(check(self.path, example=True)), [
            "first section should start on page 1", "Biber found no bibliography entries",
        ])
