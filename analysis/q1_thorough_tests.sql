\pset pager off
\timing on
SELECT 'instructor_count' AS metric, count(*) FROM instructor;
SELECT 'teaches_count' AS metric, count(*) FROM teaches;
SELECT 'course_count' AS metric, count(*) FROM course;
SELECT 'takes_count' AS metric, count(*) FROM takes;

-- verify baseline resultset cardinality
SELECT count(*) AS grouped_instructor_rows
FROM (
  SELECT instructor.name, count(*) as no_of_students
  FROM instructor
  INNER JOIN teaches ON instructor.ID = teaches.ID
  INNER JOIN course  ON teaches.course_id = course.course_id
  INNER JOIN takes   ON course.course_id = takes.course_id
  GROUP BY instructor.name
) q;

DROP INDEX IF EXISTS idx_instructor_name_nonclustered;
ANALYZE;
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT instructor.name, count(*) as no_of_students
FROM instructor
INNER JOIN teaches ON instructor.ID = teaches.ID
INNER JOIN course  ON teaches.course_id = course.course_id
INNER JOIN takes   ON course.course_id = takes.course_id
GROUP BY instructor.name
ORDER BY no_of_students DESC;

CREATE INDEX idx_instructor_name_nonclustered ON instructor(name);
ANALYZE instructor;
EXPLAIN (ANALYZE, BUFFERS, VERBOSE)
SELECT instructor.name, count(*) as no_of_students
FROM instructor
INNER JOIN teaches ON instructor.ID = teaches.ID
INNER JOIN course  ON teaches.course_id = course.course_id
INNER JOIN takes   ON course.course_id = takes.course_id
GROUP BY instructor.name
ORDER BY no_of_students DESC;

-- Show resulting top 10 rows for sanity
SELECT instructor.name, count(*) as no_of_students
FROM instructor
INNER JOIN teaches ON instructor.ID = teaches.ID
INNER JOIN course  ON teaches.course_id = course.course_id
INNER JOIN takes   ON course.course_id = takes.course_id
GROUP BY instructor.name
ORDER BY no_of_students DESC
LIMIT 10;
