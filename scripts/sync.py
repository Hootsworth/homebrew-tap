"""Refresh only LinkUp's stable version and the two macOS checksums."""
import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.request import Request, urlopen

REPO = 'Hootsworth/LinkUp'
CASK = Path('Casks/linkup.rb')
PATTERN = r'\d+\.\d+\.\d+'


def version_number(version):
    if not re.fullmatch(PATTERN, version):
        raise ValueError('Expected a stable numeric release')
    return tuple(int(x) for x in version.split('.'))


def build_cask(old, release, sums):
    if release['draft'] or release['prerelease']:
        raise ValueError('Expected a published stable release')
    tag = release['tag_name']
    version = tag[1:]
    current = re.search(r'^  version "([^"]+)"', old, re.M).group(1)
    if not tag.startswith('v') or version_number(version) < version_number(current):
        raise ValueError('Invalid tag or rollback')
    assets = {a['name']:a for a in release['assets']}
    digests = {}
    for arch in ('aarch64','x64'):
        name = f'LinkUp_{arch}.dmg'
        asset = assets[name]
        url = f'https://github.com/{REPO}/releases/download/{tag}/{name}'
        if asset['browser_download_url'] != url or asset['state'] != 'uploaded':
            raise ValueError('Unexpected installer')
        checksum = sums[name]
        if not re.fullmatch('[a-f0-9]{64}', checksum) or asset['digest'] != 'sha256:' + checksum:
            raise ValueError('Release digest mismatch')
        digests[arch] = checksum
    updated = old.replace(f'  version "{current}"',f'  version "{version}"')
    for cpu, arch in [('arm','aarch64'),('intel','x64')]:
        updated, count = re.subn(rf'({cpu}: +")[a-f0-9]{{64}}"',lambda m:m[1]+digests[arch]+'"',updated)
        if count != 1:
            raise ValueError('Unexpected cask format')
    if current == version and updated != old:
        raise ValueError('The published installer changed without a version bump')
    return updated


def main():
    release = json.load(sys.stdin)
    tag = release['tag_name']
    if not re.fullmatch('v' + PATTERN, tag):
        raise ValueError('Invalid release tag')
    url = f'https://github.com/{REPO}/releases/download/{tag}/SHA256SUMS'
    with urlopen(Request(url, headers={'User-Agent':'LinkUp-tap'}),timeout=30) as source:
        body = source.read(65536)
    digest = next(a['digest'] for a in release['assets'] if a['name']=='SHA256SUMS')
    if digest != 'sha256:' + hashlib.sha256(body).hexdigest():
        raise ValueError('Checksum list digest mismatch')
    sums = {name:h for h,name in (row.split() for row in body.decode().splitlines())}
    updated = build_cask(CASK.read_text(), release, sums)
    CASK.write_text(updated)


if __name__ == '__main__':
    main()
