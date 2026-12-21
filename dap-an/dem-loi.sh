#!/bin/bash
# Lời giải bài tập cuối video. Cách dùng: ./dem-loi.sh logs
THU_MUC="$1"
SO_TEP=$(find "$THU_MUC" -name "*.log" | wc -l)
SO_LOI=$(grep -r --include="*.log" ERROR "$THU_MUC" | wc -l)
echo "Số tệp .log: $SO_TEP"
echo "Tổng số dòng ERROR: $SO_LOI"
