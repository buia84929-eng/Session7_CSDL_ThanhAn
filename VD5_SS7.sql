/*
SCALAR SUBQUERY trong SELECT là:
- Subquery trả về 1 giá trị duy nhất (ví dụ: AVG toàn bảng)
Tác dụng:
- Cho phép lấy giá trị tổng quan (AVG toàn bộ khóa học)
  nhưng KHÔNG làm mất từng dòng chi tiết
-> Mỗi dòng khóa học vẫn giữ nguyên
-> Đồng thời trừ đi cùng 1 giá trị trung bình
=> Giải quyết bài toán: vừa xem chi tiết (từng khóa),
   vừa so sánh với tổng quan (giá trung bình)
*/
USE SS7;
SELECT title, price, (price - (SELECT AVG(price) FROM Courses)) AS Price_Difference
FROM Courses;