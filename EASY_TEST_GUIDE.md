# Hướng dẫn Kiểm thử NullpoMino (Dễ hiểu)

Tài liệu này giúp bạn thực hiện 200 test case trong file CSV một cách nhanh chóng bằng cách sử dụng script `.\run_test.ps1`.

---

## 1. Cách ánh xạ (Map) ID sang lệnh chạy

Đây là bảng quan trọng nhất để bạn biết ID nào cần dùng lệnh nào và dấu hiệu kiểm tra là gì:

| Nhóm ID | Loại Test | Lệnh chạy | Dấu hiệu/Hành động của bạn |
| :--- | :--- | :--- | :--- |
| **NM-SMK** | Smoke (Khởi động) | `.\run_test.ps1 game` | Thấy màn hình hiện lên là **PASS**. |
| **NM-FNC-MV**| Functional (Di chuyển) | `.\run_test.ps1 game` | Nhấn phím mũi tên, thấy gạch di chuyển là **PASS**. |
| **NM-CFG** | Configuration (Cấu hình) | `.\run_test.ps1 rule` | Chỉnh thông số trong Rule Editor, Save lại thấy không lỗi là **PASS**. |
| **NM-USB** | Usability (Giao diện) | `.\run_test.ps1 game` | Duyệt menu, xem màu sắc, phông chữ có dễ nhìn không. |
| **NM-MP** | Multiplayer (Mạng) | `.\run_test.ps1 server`| Chạy server, thử kết nối từ 2 cửa sổ game. |

---

## 2. Giải thích về dấu hiệu kiểm thử (Signs)

Vì đây là kiểm thử thủ công (Manual Test), hệ thống không tự báo Pass/Fail. Bạn cần quan sát các dấu hiệu cụ thể:

### Ví dụ với NM-USB-003 (Kiểm tra phản hồi giao diện):
*   **Bước 1:** Bạn chạy lệnh `.\run_test.ps1 game`.
*   **Bước 2:** Bạn dùng chuột hoặc bàn phím di chuyển qua lại giữa các menu (Marathon, Extreme, Config...).
*   **Bước 3 (Kiểm tra dấu hiệu):** Khi bạn chọn một dòng, nó có đổi màu không? Có âm thanh "tinh" phát ra không? Nếu mọi thứ mượt mà, bạn ghi vào báo cáo: **ID NM-USB-003 -> PASS**.

---

## 3. Danh sách lệnh nhanh

| Lệnh | Chức năng |
| :--- | :--- |
| `.\run_test.ps1 game` | Mở Game (Swing GUI) để test gameplay và giao diện. |
| `.\run_test.ps1 rule` | Mở Rule Editor để test cấu hình và luật chơi. |
| `.\run_test.ps1 server`| Mở NetServer để test tính năng chơi mạng. |
| `.\run_test.ps1 list`  | Xem lại danh sách các lệnh này. |

---

## 4. Quy trình thực hiện
1.  Mở file `NullpoMino_TestCases.csv` để xem ID cần test.
2.  Tra bảng ở mục 1 để biết lệnh cần chạy.
3.  Thực hiện hành động tương ứng và quan sát kết quả.
4.  Ghi lại kết quả (Pass/Fail) vào file báo cáo của bạn.

*Chúc bạn kiểm thử thành công!*
