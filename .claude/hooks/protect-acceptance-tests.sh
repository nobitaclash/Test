#!/usr/bin/env bash
# Chặn agent code ghi vào thư mục test nghiệm thu đã khóa.
# Thư mục lấy từ dòng "acceptance_dir:" trong product/STATE.md, mặc định tests/acceptance.
python3 -c '
import json, os, re, sys

try:
    data = json.load(sys.stdin)
except Exception:
    sys.exit(0)

target = (data.get("tool_input") or {}).get("file_path") or (data.get("tool_input") or {}).get("notebook_path")
if not target:
    sys.exit(0)

root = os.path.realpath(os.environ.get("CLAUDE_PROJECT_DIR") or data.get("cwd") or os.getcwd())
locked = "tests/acceptance"
try:
    with open(os.path.join(root, "product", "STATE.md"), encoding="utf-8") as fh:
        for line in fh:
            m = re.match(r"\s*acceptance_dir:\s*(\S+)", line)
            if m:
                locked = m.group(1).strip("`\"'"'"'")
                break
except OSError:
    pass

locked_abs = os.path.realpath(os.path.join(root, locked))
if not os.path.isabs(target):
    target = os.path.join(data.get("cwd") or root, target)
target_abs = os.path.realpath(target)

# Trong worktree, thư mục khóa nằm ở cùng đường dẫn tương đối tính từ gốc worktree.
rel_hit = ("/" + locked.strip("/") + "/") in (target_abs + "/")

if target_abs == locked_abs or target_abs.startswith(locked_abs + os.sep) or rel_hit:
    sys.stderr.write(
        "Bị chặn: %s nằm trong thư mục test nghiệm thu đã khóa (%s). "
        "Nếu test sai so với spec, dừng lại và báo người điều phối.\n" % (target, locked))
    sys.exit(2)
sys.exit(0)
'
