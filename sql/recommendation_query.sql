SELECT DISTINCT c.course_id, c.title
FROM courses c
JOIN course_skills cs ON c.course_id = cs.course_id
WHERE cs.skill_id NOT IN (
    SELECT cs.skill_id
    FROM enrollments e
    JOIN course_skills cs ON e.course_id = cs.course_id
    WHERE e.student_id = 101
)
AND c.course_id NOT IN (
    SELECT course_id FROM enrollments WHERE student_id = 101
);
