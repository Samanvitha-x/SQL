-- Database design & normalization notes
-- 1NF: each cell has one atomic value; avoid repeating groups.
-- 2NF: 1NF + every non-key attribute depends on the whole candidate key.
-- 3NF: 2NF + no transitive dependency of non-key attributes on a key.
-- BCNF: every determinant is a candidate key.

-- Example denormalized concept:
-- Student(student_id, student_name, course1, course2)
-- A 1NF design can use:
-- Student(student_id, student_name)
-- Enrollment(student_id, course_id)
-- Course(course_id, course_name)

-- Keys:
-- Primary key: uniquely identifies row; cannot be NULL.
-- Candidate key: minimal attribute set that uniquely identifies row.
-- Foreign key: enforces relationship to referenced key.
-- Composite key: key made from multiple columns.
-- Alternate key: candidate key not selected as primary key.

-- DELETE vs TRUNCATE vs DROP:
-- DELETE removes selected/all rows; supports WHERE; transaction behavior depends on engine.
-- TRUNCATE removes all rows and resets auto-increment in MySQL; no WHERE.
-- DROP removes the table itself.
