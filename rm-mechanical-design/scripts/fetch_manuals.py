"""Download missing referee manuals from the original RoboMaster server on request."""
import hashlib
import json
import os
from pathlib import Path
from tempfile import NamedTemporaryFile
from urllib.parse import urlsplit
from urllib.request import urlopen

ASSETS = Path(__file__).resolve().parents[1] / "assets"
DEST = ASSETS / "2027"


def download(item):
    relative = item["file"]
    path = DEST / relative
    if path.parent not in (DEST, DEST / "manuals") or path.suffix != ".pdf":
        raise ValueError("Unexpected file name")
    if path.exists():
        if hashlib.sha256(path.read_bytes()).hexdigest() != item["sha256"]:
            raise ValueError("Different local file kept")
        return "OK"
    url = urlsplit(item["url"])
    if url.scheme != "https" or url.netloc != "bbs-web-static.robomaster.com":
        raise ValueError("Unexpected source")
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.parent.resolve() != path.parent:
        raise ValueError("Unexpected linked directory")
    with urlopen(item["url"], timeout=45) as response:
        data = response.read(item["bytes"] + 1)
    if len(data) != item["bytes"] or hashlib.sha256(data).hexdigest() != item["sha256"]:
        raise ValueError("The download does not match this edition")
    with NamedTemporaryFile(dir=path.parent, delete=False) as tmp:
        pending = Path(tmp.name)
        tmp.write(data)
    try:
        os.link(pending, path)
    finally:
        pending.unlink()
    return "Downloaded"


def main():
    failures = 0
    for item in json.loads((ASSETS / "sources.json").read_text(encoding="utf-8")):
        name = item["file"]
        if name != "Referee-V1.5.pdf" and not name.startswith("manuals/"):
            continue
        try:
            print(download(item), name)
        except (ValueError, OSError) as error:
            print("Check", name, error)
            failures += 1
    return int(failures > 0)


if __name__ == "__main__":
    raise SystemExit(main())
