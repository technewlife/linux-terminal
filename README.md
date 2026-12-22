# Linux và Terminal: thư mục thực hành

Mã đi kèm video **"Linux là gì? Dùng Terminal tìm 10 dòng lỗi giữa 100.000 dòng log"** của kênh TechNewLife (https://www.youtube.com/@TechNewLife?sub_confirmation=1).

Trong video, mình điều tra một ca lỗi thanh toán trên nhật ký 100.000 dòng, và học Linux qua từng bước của ca đó. Thư mục này là chỗ để bạn làm lại đúng như vậy.

## Cách dùng

Cần một máy Linux: Ubuntu trong WSL trên Windows (lệnh `wsl --install` trong Terminal chạy bằng quyền quản trị, xong khởi động lại máy), hoặc một máy Ubuntu có sẵn. Mở Ubuntu rồi gõ:

```bash
git clone https://github.com/technewlife/linux-terminal.git minishop
cd minishop
bash tao-log.sh
ls
```

`tao-log.sh` tạo thư mục `logs/` gồm `app.log` (100.000 dòng, đúng 10 dòng ERROR) và `app-cu.log` (20.000 dòng đầu, 2 dòng ERROR). Đây là nhật ký **mô phỏng**, không phải dữ liệu thật của ai.

Trong kho có:

| Tệp | Là gì |
| --- | --- |
| `tao-log.sh` | tạo nhật ký mô phỏng |
| `bao-cao.sh` | script đếm dòng lỗi (viết ở chương 8; mới tải về chưa có quyền chạy, đúng như trong video) |
| `backend/`, `web/` | web bán hàng nhỏ MiniShop dùng làm ví dụ (Node.js) |
| `dap-an/` | `tat-ca.sh` (gõ ở chương 8) và `dem-loi.sh` (lời giải bài tập cuối video); thử làm trước khi xem |

## Các lệnh trong video, theo chương

Chương 2 (đi lại trong cây thư mục):

```bash
pwd            # đang đứng ở đâu
ls             # có gì trong thư mục này
ls -l          # danh sách dài
ls -lh         # kích thước dễ đọc
ls -la         # cả tệp ẩn
cd minishop    # đi vào thư mục
cd ..          # lên một cấp
cd ~           # về thư mục nhà
```

Chương 3 (làm việc với tệp):

```bash
mkdir thu-nghiem
touch a.txt
cp a.txt b.txt
mv b.txt c.txt
rm c.txt
mkdir -p tam/a
rm -r tam
cat a.txt
head -n 3 logs/app.log
tail -n 3 logs/app.log
less logs/app.log      # phím cách: xuống, q: thoát
tail -f dang-chay.log  # theo dõi trực tiếp, Ctrl C để dừng
echo "dong 1" > r.txt  # ghi đè
echo "dong 2" >> r.txt # ghi thêm
```

Chương 4 (điều tra lỗi):

```bash
grep ERROR logs/app.log
grep -n ERROR logs/app.log
grep -c ERROR logs/app.log
grep -i error logs/app.log
grep -v INFO logs/app.log
grep -rc ERROR logs
ls logs | wc -l
cut -d' ' -f3 logs/app.log | sort | uniq -c | sort -rn
find . -name "*.log"
du -sh * | sort -h
```

Chương 5 (quyền):

```bash
ls -l bao-cao.sh
chmod +x bao-cao.sh
./bao-cao.sh logs/app.log
chmod 755 tên-tệp-script
chmod 644 tên-tệp-thường
chmod 600 tên-tệp-bí-mật
sudo apt update
```

Chương 6 (tiến trình và cổng):

```bash
ps aux
top
python3 -m http.server 3000
ss -ltnp
kill PID
```

Chương 7 (PATH, biến, cài phần mềm):

```bash
which python3
echo "$PATH" | tr ':' '\n'
CHAO="Xin chao"
echo $CHAO
export CHAO
sudo apt install tree
curl -I https://example.com
```

Chương 8 (script):

```bash
./bao-cao.sh logs/app.log
bash dap-an/tat-ca.sh        # hoặc chép ra ngoài rồi chmod +x
```

Chương 9 (phím tắt): mũi tên lên (gọi lại lệnh), `Ctrl R` (tìm trong lịch sử), `!!` (chạy lại lệnh trước), `man ls` hoặc `ls --help`.

## Bài tập cuối video

Viết `dem-loi.sh` nhận vào một thư mục chứa nhật ký (như `logs`) rồi in hai con số: có bao nhiêu tệp `.log`, và tổng cộng bao nhiêu dòng ERROR. Với thư mục `logs/` chuẩn từ `tao-log.sh`, kết quả đúng là **2 tệp** và **12 dòng ERROR**. Lời giải để ở `dap-an/dem-loi.sh`.

## Lưu ý an toàn

- Thử lệnh nguy hiểm (`rm -r`, `chmod`) trong thư mục thử, đừng thử ở thư mục thật.
- Đừng dán một dòng lệnh dài trên mạng khi chưa đọc nó làm gì.
- Đừng `chmod 777`: cấp vừa đủ quyền cho đúng người.
