#!/usr/bin/env bash
# Chặn agent push thẳng lên main/master và force push. Người dùng merge qua PR.
cmd=$(python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))' 2>/dev/null)
case "$cmd" in *"git push"*) ;; *) exit 0 ;; esac

deny() { echo "$1" >&2; exit 2; }

if printf '%s' "$cmd" | grep -Eq -- '(^|[[:space:]])(--force|-f|--force-with-lease)([[:space:]=]|$)'; then
  deny "Bị chặn: không force push. Push bình thường lên nhánh làm việc."
fi
if printf '%s' "$cmd" | grep -Eq 'git push.*[[:space:]:](main|master)([[:space:]]|$)'; then
  deny "Bị chặn: không push lên main. Push nhánh làm việc và mở PR để người dùng merge."
fi
branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
if [ "$branch" = "main" ] || [ "$branch" = "master" ]; then
  deny "Bị chặn: đang ở nhánh $branch. Tạo nhánh làm việc rồi push nhánh đó và mở PR."
fi
exit 0
