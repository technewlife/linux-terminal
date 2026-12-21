#!/bin/bash
# Đếm dòng lỗi trong một tệp nhật ký
LOG="$1"
LOI=$(grep -c ERROR "$LOG")
echo "Có $LOI dòng lỗi trong $LOG"
if [ "$LOI" -gt 0 ]; then
  echo "CẢNH BÁO: cần kiểm tra"
fi
