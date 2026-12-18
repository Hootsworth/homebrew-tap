import unittest
from sync import build_cask, CASK, REPO


class SyncTest(unittest.TestCase):
    def setUp(self):
        self.sums = {'LinkUp_aarch64.dmg': 'a'*64, 'LinkUp_x64.dmg': 'b'*64}
        self.release = dict(tag_name='v999.0.0', draft=False, prerelease=False, assets=[
            dict(name=name, state='uploaded', digest='sha256:'+value,
                 browser_download_url=f'https://github.com/{REPO}/releases/download/v999.0.0/{name}')
            for name, value in self.sums.items()
        ])
        self.old = CASK.read_text()

    def test_refresh(self):
        new = build_cask(self.old, self.release, self.sums)
        self.assertIn('version "999.0.0"', new)
        self.assertIn('arm:   "'+'a'*64+'"', new)
        self.assertIn('intel: "'+'b'*64+'"', new)
        self.assertEqual(new, build_cask(new, self.release, self.sums))
        with self.assertRaises(ValueError):
            build_cask(new.replace('a'*64, 'f'*64), self.release, self.sums)

    def test_reject(self):
        for change in [dict(draft=True), dict(prerelease=True), dict(tag_name='v0.0.1'),
                       dict(tag_name='v999.0.0-rc')]:
            with self.assertRaises(ValueError):
                build_cask(self.old, dict(self.release, **change), self.sums)
        self.release['assets'][0]['digest'] = 'sha256:'+'c'*64
        with self.assertRaises(ValueError):
            build_cask(self.old, self.release, self.sums)


if __name__ == '__main__':
    unittest.main()
