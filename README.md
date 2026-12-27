# ip-seg7 — Custom IP Bộ quét Pmod SSD (Đề tài 23)

Kho lưu trữ đồ án/bài thực hành thiết kế IP AXI4-Lite tùy chỉnh **`seg7_ip`** (bộ quét Pmod SSD 2 chữ số LED 7 đoạn có giải mã Hex 0–F) triển khai trên kit **Digilent Arty A7-35T** bằng **Vivado 2022.2** và **Vitis**.

- **Sinh viên:** Nguyễn Việt Hoàng (`DT070219`) — Lớp `L02` (Khoa Điện tử Vi mạch, Học viện Kỹ thuật Mật mã)
- **Video demo & media:** [https://drive.google.com/drive/folders/1oU6jAZQtTuitBoMxCwMJaDcbbsYziZJh?usp=drive_link]
## Cấu trúc thư mục

- `ip_work/seg7_ip_work/`: Mã nguồn đóng gói IP `seg7_ip` (AXI4-Lite slave, bộ quét quét chữ số ~763 Hz từ xung 100 MHz, giải mã Hex).
- `vivado_system/seg7_system/`: Project Vivado dựng Block Design MicroBlaze + AXI Uartlite + `seg7_ip_0`, file ràng buộc chân Pmod JA (`.xdc`) và luồng tạo bitstream.
- `seg7_system.xsa`: Gói phần cứng xuất ra (kèm bitstream) để tạo Platform Project trên Vitis.
- `Bao_cao_ipseg7.docx`: Báo cáo chi tiết thiết kế, mô phỏng và kiểm thử phần cứng.
- `.gitignore`: Loại trừ file tạm/cache sinh tự động của Vivado và Git.

## Bản đồ thanh ghi AXI4-Lite (`seg7_ip`)

| Offset | Thanh ghi | Mô tả |
| :--- | :--- | :--- |
| `0x00` | `slv_reg0` (CTRL) | `bit[0]` = `EN` (`1`: bật LED 7 đoạn, `0`: tắt toàn bộ) |
| `0x04` | `slv_reg1` (DATA) | `bits[3:0]`: chữ số phải (Hex `0–F`), `bits[7:4]`: chữ số trái (Hex `0–F`) |

## Hướng dẫn sử dụng nhanh

1. **Vivado:** Mở project trong `vivado_system/seg7_system`, kiểm tra IP repository trỏ tới `ip_work/seg7_ip_work`, xác nhận ràng buộc chân Pmod JA cho module SSD, chạy **Generate Bitstream** nếu cần chỉnh sửa.
2. **Vitis:** Tạo Platform Project từ `seg7_system.xsa`, tạo Application Project (ví dụ `Hello World`), ghi `0x01` vào offset `0x00` để bật hiển thị và ghi giá trị `0x00`–`0xFF` vào offset `0x04` để kiểm thử quét số.
