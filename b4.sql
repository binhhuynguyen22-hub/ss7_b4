-- Biểu thức:
-- x NOT IN (1, 2, NULL)
-- Tương đương:
-- x <> 1 AND x <> 2 AND x <> NULL
-- Vấn đề nằm ở:
-- x <> NULL
-- Trong SQL:
-- Mọi so sánh với NULL → kết quả là UNKNOWN
-- Không phải TRUE, cũng không phải FALSE

-- Chỉ giữ lại dòng có kết quả = TRUE
-- UNKNOWN bị loại
-- Kết quả: mọi dòng đều bị loại

-- để code sống sót qua đợt rác từ null thì nên vá 
SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);

-- giapr pháp tối ưu 
SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);