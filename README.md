<div align="center">

# Bài tập Linux cuối kỳ - Đề số 4

**Lời giải Đề số 4 (5 câu)**

| Họ và tên | Mã sinh viên |
| --- | --- |
| Đỗ Văn Sơn | 2300412 |

</div>

---

## Cấu trúc thư mục

```text
DoVanSon2300412_Linux_CuoiKy_De4/
|-- De_4/
|   |-- cau1/
|   |   |-- marks.csv          # File dữ liệu gốc (họ tên, mã SV, môn, điểm, học kỳ)
|   |   `-- mark_extract.csv   # Chỉ lấy cột điểm và học kỳ
|   |-- cau2/
|   |   |-- marks2.csv         # File dữ liệu bổ sung
|   |   |-- all_marks.csv      # Nối 2 file marks.csv + marks2.csv
|   |   `-- high_scores.csv    # Lọc điểm >= 8
|   |-- cau3/
|   |   `-- factorial.py       # Tính giai thừa của n
|   |-- cau4/
|   |   `-- network_info.sh    # In địa chỉ IP và tên host
|   `-- cau5/
|       `-- number_check.sh    # Kiểm tra chẵn/lẻ, dương/âm
|-- assets/                    # Ảnh chụp code và sơ đồ
|-- diagrams/
|   `-- flow.puml              # Mã nguồn sơ đồ
|-- tests/
|   `-- run_tests.sh           # Script kiểm thử
`-- README.md
```

## Sơ đồ xử lý

![Sơ đồ xử lý Đề số 4](assets/flow.png)

---

## Đề số 4

### Câu 1 (2 điểm)

Tạo file `marks.csv` gồm các trường: họ tên, mã sinh viên, môn học, điểm, học kỳ.
Sau đó lấy cột `điểm` và `học kỳ`, lưu vào `mark_extract.csv`.

Nội dung `marks.csv`:

![marks.csv](assets/cau1_marks.png)

Lệnh lấy cột điểm và học kỳ:

```bash
awk -F',' 'NR>1{print $4","$5}' marks.csv > mark_extract.csv
```

Kết quả `mark_extract.csv`:

```text
8.5,1
9.0,1
7.5,2
6.0,2
8.0,3
9.5,3
```

---

### Câu 2 (2 điểm)

Tạo thêm file `marks2.csv`, nối hai file thành `all_marks.csv`.
Dùng `grep` (kết hợp `awk`) để lọc các dòng có điểm `>= 8`, lưu ra `high_scores.csv`.

Nối hai file thành `all_marks.csv`:

```bash
head -n1 marks.csv > all_marks.csv
tail -n +2 marks.csv >> all_marks.csv
tail -n +2 marks2.csv >> all_marks.csv
```

Nội dung `all_marks.csv`:

![all_marks.csv](assets/cau2_all_marks.png)

Lọc điểm `>= 8`:

```bash
head -n1 all_marks.csv > high_scores.csv
awk -F',' 'NR>1 && $4+0>=8' all_marks.csv >> high_scores.csv
```

Kết quả `high_scores.csv`:

![high_scores.csv](assets/cau2_high_scores.png)

---

### Câu 3 (2 điểm)

Viết script Python `factorial.py` nhập số nguyên `n`, tính và in giai thừa của `n`.

Mã nguồn `factorial.py`:

![factorial.py](assets/cau3_factorial.png)

Cách chạy:

```bash
python3 factorial.py
# Nhập số nguyên n: 5
# Giai thừa của 5 là: 120
```

---

### Câu 4 (2 điểm)

Viết script `network_info.sh` in ra địa chỉ IP (`hostname -I`) và tên host (`hostname`).

Mã nguồn `network_info.sh`:

![network_info.sh](assets/cau4_network_info.png)

Cách chạy và kết quả:

```bash
chmod +x network_info.sh
./network_info.sh
# Địa chỉ IP: 10.0.0.58
# Tên host: tuan-vps
```

---

### Câu 5 (2 điểm)

Viết script `number_check.sh` nhập một số, kiểm tra chẵn/lẻ và dương/âm.

Mã nguồn `number_check.sh`:

![number_check.sh](assets/cau5_number_check.png)

Cách chạy và kết quả:

```bash
chmod +x number_check.sh
./number_check.sh
# Nhập một số: 6
# 6 là số chẵn
# 6 là số dương
```

---

## Kiểm thử

Chạy tất cả kiểm thử từ thư mục gốc của repo:

```bash
bash tests/run_tests.sh
```

Kết quả mong đợi: tất cả các bộ kiểm thử đều đánh dấu `[OK]` và kết thúc bằng
`Tat ca kiem thu PASS`.

## Yêu cầu môi trường

- Hệ điều hành Linux có Bash
- Python 3
- Các lệnh: `awk`, `head`, `tail`, `grep`, `hostname`