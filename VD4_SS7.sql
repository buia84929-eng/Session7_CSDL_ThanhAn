/*
Vì sao NOT IN bị lỗi khi có NULL?
- NOT IN (1, 2, NULL) ≈ (id != 1 AND id != 2 AND id != NULL)
- So sánh với NULL:
    id != NULL -> UNKNOWN (không phải TRUE)
- Trong logic AND:
    TRUE AND TRUE AND UNKNOWN -> UNKNOWN
- WHERE chỉ nhận TRUE
-> UNKNOWN bị loại -> toàn bộ query trả về 0 dòng
=> Chỉ cần 1 NULL trong subquery -> phá toàn bộ NOT IN
*/

-- Cách vá nhanh (lọc NULL trong subquery)
USE SS7;
SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments
    WHERE course_id IS NOT NULL
);

-- Hoặc chuyển sang dùng NOT EXISTS để an toàn tuyệt đối
SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);