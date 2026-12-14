## 1. Phân biệt `git revert` và `git reset --hard`
- `git revert` tạo ra một commit mới đảo ngược thay đổi của commit sai, giữ nguyên lịch sử commit an toàn khi đã đẩy lên remote.
- `git reset --hard` đưa nhánh lùi về commit cũ và xóa vĩnh viễn thay đổi trong working directory lẫn staging area, dễ gây xung đột lịch sử nếu nhánh đã push lên GitHub.
