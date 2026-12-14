# Giải đáp lý thuyết thực hành

## Phần 3 - Câu 6: Sự khác nhau giữa `git revert` và `git reset --hard`
- **`git revert`**: Tạo ra một commit mới có nội dung đảo ngược lại các thay đổi của commit cũ. Lịch sử Git vẫn được giữ nguyên vẹn, an toàn khi làm việc nhóm trên các nhánh đã đẩy lên remote.
- **`git reset --hard`**: Xóa bỏ hoàn toàn các commit phía sau điểm được chọn và ghi đè lại thư mục làm việc, làm mất lịch sử commit. Chỉ nên dùng ở máy cục bộ khi chưa đẩy code lên remote.

## Phần 5 - Câu 1: Giấy phép mã nguồn mở
- **(a) Loại giấy phép đã chọn:** Giấy phép **MIT** thuộc nhóm **Permissive** (giấy phép thoáng/dễ dãi).
- **(b) Điểm khác biệt chính giữa MIT và GPL-3.0:** MIT cho phép người dùng tự do sửa đổi, phân phối lại và tích hợp mã nguồn vào các dự án thương mại đóng nguồn (proprietary) mà không bắt buộc phải công khai mã nguồn mới; trong khi GPL-3.0 (Copyleft mạnh) bắt buộc mọi sản phẩm phái sinh hoặc phần mềm tích hợp mã nguồn GPL-3.0 khi phân phối đều phải mở mã nguồn dưới cùng giấy phép GPL-3.0.
- **(c) 3 phần mềm mã nguồn mở đã dùng trong bài và giấy phép:**
  1. **Linux Kernel** (Hệ điều hành Ubuntu): Giấy phép **GPL-2.0**.
  2. **Git** (Quản lý phiên bản): Giấy phép **GPL-2.0**.
  3. **GNU Bash** (Trình thông dịch dòng lệnh & Shell Script): Giấy phép **GPL-3.0**.
