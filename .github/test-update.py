"""Run the tap updater on its real cask and formula layouts with a local release API."""
from pathlib import Path
import hashlib
import io
import os
import shutil
import sys
import tempfile
import unittest
from contextlib import redirect_stdout

sys.path.insert(0, str(Path(__file__).parent))
from update import update

ROOT = Path(__file__).resolve().parents[1]


class TapUpdate(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        for folder in ("Casks", "Formula"):
            shutil.copytree(ROOT / folder, self.root / folder)
        self.addCleanup(os.chdir, Path.cwd())
        os.chdir(self.root)
        self.files = [self.root / path for path in ("Casks/podlord.rb", "Formula/podlord.rb")]
        self.version = "2099.12.31"
        self.assets = {}
        for file in self.files:
            for line in file.read_text().splitlines():
                if "# yuna-release-asset:" in line:
                    name = line.split()[-1]
                    self.assets[name] = "sha256:" + hashlib.sha256(name.encode()).hexdigest()

    def update(self, **fields):
        data = dict(tag_name=self.version, draft=False, prerelease=False,
                    assets=[dict(name=k, digest=v) for k, v in self.assets.items()])
        data.update(fields)
        output = io.StringIO()
        with redirect_stdout(output):
            update("YunaBraska/podlord", data, lambda url, timeout: io.BytesIO(url.split("/")[-1].encode()))
        return output.getvalue()

    def test_updates_both_architectures_and_repeats_without_changes(self):
        self.assertIn("Formula/podlord.rb", self.update())
        content = "".join(f.read_text() for f in self.files)
        self.assertEqual(content.count(self.version), 2)
        for digest in self.assets.values():
            self.assertEqual(content.count(digest[7:]), 1)
        self.assertEqual(self.update(), "")
        self.assertNotIn(self.version, (self.root / "Casks/sentrio.rb").read_text())

    def test_invalid_or_incomplete_release_never_changes_a_file(self):
        before = [f.read_bytes() for f in self.files]
        for invalid in [dict(draft=True), dict(prerelease=True), dict(assets=[]),
                        dict(tag_name="2099.2.30"), dict(tag_name="2001.1.1"), dict(tag_name="1.0.0")]:
            with self.subTest(invalid=invalid):
                with self.assertRaises(ValueError):
                    self.update(**invalid)
                self.assertEqual(before, [f.read_bytes() for f in self.files])

    def test_replaced_asset_of_same_version_is_not_trusted(self):
        self.update()
        self.assets[next(iter(self.assets))] = "sha256:" + "0" * 64
        with self.assertRaisesRegex(ValueError, "checksums changed"):
            self.update()

    def test_bad_download_never_partially_updates_the_tap(self):
        self.assets[next(reversed(self.assets))] = "sha256:" + "0" * 64
        with self.assertRaisesRegex(ValueError, "checksum mismatch"):
            self.update()
        self.assertFalse(any(self.version in f.read_text() for f in self.files))


if __name__ == "__main__":
    unittest.main()
