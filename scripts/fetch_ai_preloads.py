"""Run python3 scripts/fetch_ai_preloads.py prebuilts/samsung_restore_apps before building. Requires Python 3.11+."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
from pathlib import Path
import tempfile
from urllib.parse import urlsplit
from urllib.request import Request, urlopen
import xml.etree.ElementTree as ET

APPS = [
    ("SamsungNotes_4.4.48.15.apk", "000009204416", "484d3dd599355789508034ba90af9a35e09f81532564a992c131710632a467ce"),
    ("VoiceRecorder_21.5.92.11.apk", "000008999080", "4bb8e9b46be86b26ef98016370d4074d09b4c1b02abfe23fc77c2e24e29d08e3"),
]

def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()

def fetch(destination, name, product, expected):
    target = destination / name
    if target.exists():
        if digest(target) != expected:
            raise ValueError(f"Existing file differs: {target}")
        return
    protocol = ET.Element("SamsungProtocol", networkType="0", openApiVersion="37",
                          deviceModel="SM-S948B", mcc="262", mnc="01", csc="EUX", version="7.7",
                          deviceFeature="locale=en_GB||abi32=armeabi-v7a:armeabi||abi64=arm64-v8a||oneUiVersion=90000")
    params = ET.SubElement(protocol, "request", id="2303", numParam="2")
    ET.SubElement(params, "param", name="stduk").text = "0"
    ET.SubElement(params, "param", name="productID").text = product
    request = Request("https://uk-odc.samsungapps.com/ods.as", ET.tostring(protocol),
                      {"Content-Type": "text/plain"})
    with urlopen(request, timeout=30) as reply:
        url = ET.parse(reply).findtext(".//value[@name='downLoadURI']")
    if not url or not (urlsplit(url).hostname or "").endswith(".samsungapps.com"):
        raise ValueError(f"Store did not supply a Samsung download for {name}")
    with tempfile.TemporaryDirectory(dir=destination) as tmp:
        path = Path(tmp) / name
        with urlopen(urlsplit(url)._replace(scheme="https").geturl(), timeout=45) as src, path.open("wb") as out:
            while chunk := src.read(1024 * 1024):
                out.write(chunk)
        if digest(path) != expected:
            raise ValueError(f"Store payload differs from the verified {name}")
        # Publish only a complete verified download and preserve any concurrent writer.
        try:
            target.hardlink_to(path)
        except FileExistsError:
            if digest(target) != expected:
                raise
if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path)
    directory = parser.parse_args().destination
    directory.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(max_workers=2) as pool:
        jobs = [pool.submit(fetch, directory, *app) for app in APPS]
        for app, job in zip(APPS, jobs):
            job.result()
            print(directory / app[0])
