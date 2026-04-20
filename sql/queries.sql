-- Student courses
SELECT c.title
FROM Course c
JOIN Enrollment e ON c.course_id = e.course_id
WHERE e.user_id = 1;

-- Modules in course
SELECT * FROM Module WHERE course_id = 101;

-- Content versions
SELECT * FROM Content_Version WHERE content_id = 301;

-- Join query
SELECT u.name, c.title
FROM User u
JOIN Enrollment e ON u.user_id = e.user_id
JOIN Course c ON e.course_id = c.course_id;