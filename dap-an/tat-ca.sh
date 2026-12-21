#!/bin/bash
for f in logs/*.log; do
  echo "$f: $(grep -c ERROR "$f") lỗi"
done
