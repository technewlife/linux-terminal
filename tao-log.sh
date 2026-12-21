#!/bin/bash
# Tạo nhật ký mô phỏng 100.000 dòng trong một ngày (giờ tăng dần): ERROR ở các dòng chia hết 9973, WARN chia hết 997
mkdir -p logs
awk 'BEGIN{for(i=1;i<=100000;i++){
  s=int(i*0.86); g=sprintf("2026-12-20 %02d:%02d:%02d", int(s/3600), int(s/60)%60, s%60);
  if(i%9973==0)      printf("%s ERROR thanh toán thất bại, đơn %d\n", g, i);
  else if(i%997==0)  printf("%s WARN thanh toán chậm, đơn %d\n", g, i);
  else               printf("%s INFO đơn %d xử lý xong\n", g, i)}}' > logs/app.log
head -n 20000 logs/app.log > logs/app-cu.log   # nhật ký cũ: 20.000 dòng đầu, có 2 lỗi
