#!/usr/bin/env bash
# Chặn agent push thẳng lên main/master và force push. Người dùng merge qua PR.
# Chỉ xét những đoạn lệnh thật sự là "git ... push", không xét phần còn lại của dòng lệnh.
python3 -c '
import json, re, subprocess, sys

try:
    cmd = json.load(sys.stdin).get("tool_input", {}).get("command", "")
except Exception:
    sys.exit(0)

def deny(msg):
    sys.stderr.write(msg + "\n")
    sys.exit(2)

for seg in re.split(r"&&|\|\||[;|\n]", cmd):
    words = seg.split()
    if len(words) < 2 or words[0] != "git" or "push" not in words[1:]:
        continue
    args = words[words.index("push") + 1:]
    if any(a in ("-f", "--force") or a.startswith("--force-with-lease") or a.startswith("+") for a in args):
        deny("Bị chặn: không force push. Push bình thường lên nhánh làm việc.")
    refs = [a for a in args if not a.startswith("-")][1:]
    if any(r.split(":")[-1] in ("main", "master") for r in refs):
        deny("Bị chặn: không push lên main. Push nhánh làm việc và mở PR để người dùng merge.")
    if not refs:
        try:
            branch = subprocess.run(["git", "rev-parse", "--abbrev-ref", "HEAD"],
                                    capture_output=True, text=True).stdout.strip()
        except Exception:
            branch = ""
        if branch in ("main", "master"):
            deny("Bị chặn: đang ở nhánh %s. Tạo nhánh làm việc rồi push nhánh đó và mở PR." % branch)
sys.exit(0)
'
