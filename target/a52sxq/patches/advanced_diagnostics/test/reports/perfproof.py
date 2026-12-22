"""Offline symptom replay for coverage.md rows 37, 39, 41 only.
Run fair-run 1 1 python3 -B perfproof.py. Exit 2 if any evidence is incomplete.
This reads only pinned fixture bytes. OCR output never leaves memory.
"""
import hashlib
import os
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path.home() / "agents/oneui9-reports/attachments"
CASES = {
    37: ("10205", "6a9adaa8341e1ffe52cde5abe0c667ca000ea9e00ee9f1caa294b6c55d45c393.jpg",
         "d2b3b13aad10f991285516eb3cff742d7f269015d5de080b97769f4e043189b8", "kernel_switch_incomplete"),
    39: ("10727", "d6f386dbdb522b064885293b1a5a148a0fa787cb4c6b5db045da7065c4f332e6.jpg",
         "07692cf25793bab1f09a0ae5aef5588be50cbf167dd501a042b73f18146ba9d5", "recovery_data_unmounted"),
    41: ("9969", "e44bc0ee4c6150fab250f92df67551b8e0d03ca67d06a5ecb9314999ffafe4c8.txt",
         "491cbb112c936e6c5f8382640f39419115f07eac3f5e5c391777b418f57eccec", "gpu_limit_450"),
}


def observe(row, text):
    """False means insufficient evidence. No inference of cause or healthy behavior."""
    if row == 37:
        return bool(re.search(r"Kernel switch did not complete\s+5\.4 \(default\) was not installed or did not start", text))
    if row == 39:
        return all(s in text for s in ("ERROR: /data is not mounted in the recovery",
                    "/data must be mounted to install this build", "Updater process ended with ERROR: 1"))
    if row != 41:
        raise ValueError("unrecognized report")
    # Require both a matching KGSL request transition and a sustained sampled
    # cap. No frame timings or operating frequency are present in this input.
    requests = re.findall(r"^\s*HyPerThread-(\d+)\s+\(\s*(\d+)\).*? (\d+\.\d+): "
                          r"dev_pm_qos_update_request: device=3d00000\.qcom,kgsl-3d0 "
                          r"type=0x4 new_value=(\d+)$", text, re.M)
    samples = [(float(t), int(limit)) for t, limit in re.findall(
        r"^up=(\d+\.\d+) limit=(\d+) busy=\d+ %$", text, re.M)]
    if len(requests) < 2 or len(samples) != 40:
        return False
    prev, end = requests[-2:]
    return (prev[:2] == end[:2] and (prev[3], end[3]) == ("550000","450000")
            and float(prev[2]) < samples[1][0] < float(end[2]) < samples[2][0]
            and all(0 < b[0]-a[0] < 2 for a,b in zip(samples,samples[1:]))
            and [v for _,v in samples] == [450,550]+[450]*38)


def replay(row, root=ROOT):
    report, name, digest, finding = CASES[row]
    data = (root/name).read_bytes()
    if hashlib.sha256(data).hexdigest() != digest:
        raise ValueError("input mismatch")
    if name.endswith(".jpg"):
        data = subprocess.run(["tesseract","stdin","stdout","-l","eng","--psm","6"],
                              input=data, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
                              check=True, timeout=30, env=dict(os.environ,OMP_THREAD_LIMIT="1")).stdout
    text = data.decode("utf-8",errors="replace")
    if not observe(row,text):
        raise ValueError("observation missing")
    controls = {
        37: [("did not complete","completed"),("5.4 (default)","6.12 (experimental)")],
        39: [("not mounted","mounted"),("ended with ERROR: 1","completed successfully")],
        41: [("new_value=450000","new_value=550000"),("limit=450","limit=550")],
    }
    for old,new in controls[row]:
        if observe(row,text.replace(old,new)):
            raise ValueError("counterexample escaped")
    return finding


def main():
    status = 0
    for row,(report,_,_,_) in CASES.items():
        try:
            print(row, report, replay(row), "controls=2")
        except (OSError,ValueError,subprocess.SubprocessError) as error:
            status = 2
            print(row,report,"INCOMPLETE",type(error).__name__)
    return status


if __name__ == "__main__":
    sys.exit(main())
