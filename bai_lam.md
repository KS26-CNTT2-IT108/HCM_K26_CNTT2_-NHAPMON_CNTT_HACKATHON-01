# BÀI LÀM – HACKATHON 02

- **Mã đề:** 01
- **Họ tên:**LƯƠNG THANH THƯ
- **Lớp:**CNTT2
- **Link repository:**
- **Hệ điều hành (Windows/macOS):**Windows

## 4.2. Thao tác máy tính cơ bản bằng CLI

### Các lệnh đã chạy

```shell
pwd
ls -Force
mv ghi_chu_ban_giao.txt .\docs\
mkdir backup
cp .\data\ban_ve_thang_1.xlsx .\backup\
rm *.tmp
cd .\logs\
ls
cd ..
Get-Childitem -Force -Recurse
```

### Kết quả liệt kê toàn bộ dự án (Windows: Get-ChildItem -Recurse -Force; macOS: ls -aR)

```text
 Directory: D:\starter-kit (4)\starter-kit\ho-boi-website


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
d-----        12/19/2026   9:07 AM                backup
d-----        12/19/2026   9:04 AM                data
d-----        12/19/2026   9:06 AM                docs
d-----        12/19/2026   9:02 AM                evidence
d-----        12/19/2026   9:04 AM                logs
d-----        12/19/2026   9:01 AM                web
------         11/3/2026   7:06 AM             74 .env
-a----         11/3/2026   7:06 AM           2407 bai_lam.md


    Directory: D:\starter-kit (4)\starter-kit\ho-boi-website\backup


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
-a----         11/3/2026   7:06 AM           6106 ban_ve_thang_1.xlsx


    Directory: D:\starter-kit (4)\starter-kit\ho-boi-website\data


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
-a----         11/3/2026   7:06 AM           6106 ban_ve_thang_1.xlsx


    Directory: D:\starter-kit (4)\starter-kit\ho-boi-website\docs


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
-a----         11/3/2026   7:06 AM            158 ghi_chu_ban_giao.txt


    Directory: D:\starter-kit (4)\starter-kit\ho-boi-website\logs


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
-a----         11/3/2026   7:06 AM            972 visit.log


    Directory: D:\starter-kit (4)\starter-kit\ho-boi-website\web


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
d-----        12/19/2026   9:01 AM                images
------         11/3/2026   7:06 AM            574 app.js
------         11/3/2026   7:06 AM            507 index.html
------         11/3/2026   7:06 AM            460 style.css


    Directory: D:\starter-kit (4)\starter-kit\ho-boi-website\web\images


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
------         11/3/2026   7:06 AM           3061 logo-aquazone.png


PS D:\starter-kit (4)\starter-kit\ho-boi-website>
```

## 4.3. Lọc log truy cập website

### a) Lệnh lọc các dòng status=500

```shell
Get-content logs/visit.log |Select-String "status=500" > logs/loi_500.txt
Get-content logs/loi_500.txt
```

### 2 dòng đầu tiên trong logs/loi_500.txt

```text
2026-01-28 08:24:34 POST /api/thanh-toan status=500
2026-01-28 08:28:45 POST /api/thanh-toan status=500
```

### b) Lệnh đếm số dòng status=404 và kết quả

```shell
(Get-content logs/visit.log |Select-String "status=404").count
```

```text
4
```

## 4.4. Chạy script tong_hop (.ps1 hoặc .sh)

### Lệnh chạy (Windows: nếu dùng Phụ lục 2 thì ghi cả 2 lệnh)

```shell
@'
# Script: tong_hop.ps1
# Tac gia: Luong Thanh Thu
# Ngay tao: 19-12-2026
Write-Host "Dang tao bao cao..."
"=== BAO CO SU CAO WEBSITE ===" > logs/.tong_hop.txt
Get-content logs/visit.log |Select-String "status=404" >> logs/tong_hop.txt
Get-content logs/visit.log |Select-String "status=500" |Measure-Object >> logs/tong_hop.txt
Write-Host "Hoan thanh!"
'@ |Set-content tong-hop.ps1
Get-content .\tong_hop.ps1
.\tong_hop.ps1
```

### Nội dung file logs/tong_hop.txt

```text
# Script: tong_hop.ps1
# Tac gia: Luong Thanh Thu
# Ngay tao: 19-12-2026
Write-Host "Dang tao bao cao..."
"=== BAO CO SU CAO WEBSITE ===" > logs/.tong_hop.txt
Get-content logs/visit.log |Select-String "status=404" >> logs/tong_hop.txt
Get-content logs/visit.log |Select-String "status=500" |Measure-Object >> logs/tong_hop.txt
Write-Host "Hoan thanh!"
```

## 4.5. README.md và bảo vệ thông tin bí mật

> README.md, .gitignore và .env.example được chấm trực tiếp trên file ở gốc dự án. Đánh dấu `[x]` vào các mục đã làm để tự kiểm tra.

- [ ] README.md: Heading 1, mô tả có **in đậm** và *in nghiêng*, bảng, code block, task list, blockquote
- [ ] .gitignore có dòng `.env` (tên file đúng, không có đuôi .txt)
- [ ] .env.example có đủ tên biến, giá trị để trống (tên file đúng, không có đuôi .txt)

## 4.6. Kiểm tra trang web bằng DevTools (F12) và báo cáo lỗi

### Bảng lỗi

| STT | Tab DevTools phát hiện lỗi | Tên file hoặc thông báo lỗi | Cách khắc phục |
| --- | --- | --- | --- |
| 1 |  |  |  |
| 2 |  |  |  |

> Ảnh chụp màn hình lưu trong thư mục `evidence/` (network.png, console.png).

### Báo cáo lỗi gửi trưởng nhóm

- **Context:** 
- **Expected:** 
- **Actual:** 
- **Log:** 

### Câu tìm kiếm Google

```text
(Ghi câu tìm kiếm vào đây – xoá dòng này)

```

## 4.7. Excel

> Phần Excel được chấm trực tiếp trên file `data/ban_ve_thang_1.xlsx`, không cần ghi vào đây.
