#!/usr/bin/env bash
# Tester chỉ được ghi tệp trong reports/quality-review/. Mọi chỗ khác bị chặn.
python3 -c '
import json, os, sys

try:
    data = json.load(sys.stdin)
except Exception:
    sys.exit(0)

tool_input = data.get("tool_input") or {}
target = tool_input.get("file_path") or tool_input.get("notebook_path")
if not target:
    sys.exit(0)

if not os.path.isabs(target):
    target = os.path.join(data.get("cwd") or os.getcwd(), target)
target_abs = os.path.realpath(target)

if "/reports/quality-review/" in target_abs + "/":
    sys.exit(0)

sys.stderr.write(
    "Bị chặn: tester chỉ ghi báo cáo trong reports/quality-review/, không sửa %s. "
    "Ghi vấn đề vào báo cáo để agent sửa lỗi xử lý.\n" % target)
sys.exit(2)
'
