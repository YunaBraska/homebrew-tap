"""Apply one stable GitHub release to every declared tap asset, or change nothing."""
from datetime import date
import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.request import urlopen


def date_version(tag):
    if not re.fullmatch(r"20\d\d\.[1-9]\d?\.[1-9]\d?", tag):
        raise ValueError(f"Not a release date: {tag}")
    return date(*map(int, tag.split(".")))


def update(repository, release, download=urlopen):
    if not re.fullmatch(r"YunaBraska/[\w.-]+", repository):
        raise ValueError(f"Unexpected repository: {repository}")
    if release["draft"] or release["prerelease"]:
        raise ValueError("Only public stable releases are allowed")
    tag = release["tag_name"]
    version = date_version(tag)
    assets = {asset["name"]: asset["digest"] for asset in release["assets"]}
    edits = {}
    files = sorted(Path("Casks").glob("*.rb")) + sorted(Path("Formula").glob("*.rb"))
    for path in files:
        source = path.read_text()
        if re.findall(r"(?m)^\s*# yuna-release: (\S+)$", source) != [repository]:
            continue
        old, = re.findall(r'(?m)^  version "([^"]+)"$', source)
        if date_version(old) > version:
            raise ValueError(f"Refusing downgrade of {path}")
        names = [name.replace("{version}", tag) for name in
                 re.findall(r"(?m)^\s*# yuna-release-asset: (\S+)$", source)]
        slots = list(re.finditer(r'(?m)^\s*(sha256 arm:|intel:|sha256)\s+"([0-9a-f]{64})"', source))
        if not names or len(names) != len(slots) or len(set(names)) != len(names):
            raise ValueError(f"Ambiguous asset declarations in {path}")
        if "sha256 arm:" in source:
            names = [next(name for name in names if re.search(pattern, name)) for pattern in
                     (r"-arm64\.", r"-(?:x64|x86_64|amd64)\.")]
            if [s[1] for s in slots] != ["sha256 arm:", "intel:"] or len(set(names)) != 2:
                raise ValueError(f"Unexpected architecture slots in {path}")
        result = source
        for slot, name in zip(slots, names):
            digest = assets.get(name)
            if not digest or not re.fullmatch(r"sha256:[0-9a-f]{64}", digest):
                raise ValueError(f"Missing asset or SHA-256: {name}")
            if tag != old:
                url = f"https://github.com/{repository}/releases/download/{tag}/{name}"
                with download(url, timeout=60) as response:
                    sha = hashlib.sha256()
                    for block in iter(lambda: response.read(1024 * 1024), b""):
                        sha.update(block)
                    if sha.hexdigest() != digest[7:]:
                        raise ValueError(f"Asset checksum mismatch: {url}")
            result = result[:slot.start(2)] + digest[7:] + result[slot.end(2):]
        if result != source and tag == old:
            raise ValueError(f"Published checksums changed for {path} {tag}")
        if tag != old:
            edits[path] = result.replace(f'  version "{old}"', f'  version "{tag}"')
    for path, content in edits.items():
        path.write_text(content)
        print(path)


if __name__ == "__main__":
    update(sys.argv[1], json.load(sys.stdin))
