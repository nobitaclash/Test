#!/usr/bin/env bash
# Đầu phiên: nếu đang có một lượt quality-loop dở dang thì đưa trạng thái vào ngữ cảnh.
status="${CLAUDE_PROJECT_DIR:-.}/reports/quality-review/STATUS.md"
test -e "$status" || exit 0
echo "Đang có một lượt /quality-loop dở dang. Trạng thái gần nhất (reports/quality-review/STATUS.md):"
head -n 60 "$status"
exit 0
