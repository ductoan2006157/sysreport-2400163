## 1. Phân biệt `git revert` và `git reset --hard`
- `git revert` tạo ra một commit mới đảo ngược thay đổi của commit sai, giữ nguyên lịch sử commit an toàn khi nhánh đã đẩy lên remote.
- `git reset --hard` đưa nhánh lùi về commit cũ và xóa vĩnh viễn thay đổi trong working directory lẫn staging area, dễ gây xung đột lịch sử nếu nhánh đã push lên GitHub.

## 2. Câu hỏi về giấy phép mã nguồn mở
- **(a) Loại giấy phép:** MIT là giấy phép **permissive** (cho phép tự do).
- **(b) Điểm khác biệt chính giữa MIT và GPL-3.0:** MIT cho phép sử dụng, sửa đổi và phân phối lại mã nguồn (kể cả trong phần mềm đóng/thương mại) chỉ cần giữ nguyên thông báo bản quyền và giấy phép MIT; trong khi GPL-3.0 là giấy phép copyleft yêu cầu các phiên bản phái sinh hoặc phần mềm phân phối kèm phải giữ cùng giấy phép GPL-3.0 và mở mã nguồn tương ứng.
- **(c) 3 phần mềm mã nguồn mở đã dùng trong bài và giấy phép của chúng:**
  1. Git — giấy phép **GPL-2.0**
  2. Linux kernel — giấy phép **GPL-2.0**
  3. Bash (GNU Bourne-Again SHell) — giấy phép **GPL-3.0**
