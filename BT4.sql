SELECT * 
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e
    WHERE e.course_id = c.id          -- Tương quan
      AND e.course_id IS NOT NULL     -- Phòng NULL (dù ít cần thiết hơn)
);