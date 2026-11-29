--- All problems, ordered by title
SELECT * 
FROM problems 
ORDER BY title;

--- One problem by ID
SELECT *
FROM problems
WHERE id = 1;

--- Sample test cases for a problem
SELECT input, expected_output
FROM test_cases
WHERE problem_id = 1 AND is_sample = TRUE
ORDER BY id;

--- Latest 10 submissions
SELECT id, problem_id, status, created_at
FROM submissions 
ORDER BY created_at DESC 
LIMIT 10;

--- Queued submissions, oldest first
SELECT id 
FROM submissions 
WHERE status='queued' 
ORDER BY created_at;

--- Submissions for one problem
SELECT id, user_id, language, status, attempts, created_at
FROM submissions
WHERE problem_id = 1
ORDER BY created_at DESC;

--- Count of submissions by status
SELECT status, COUNT(*) AS submission_count
FROM submissions
GROUP BY status
ORDER BY submission_count DESC;

--- Problems with more than 2 submissions
SELECT p.id, p.title, COUNT(s.id) AS total_submissions
FROM problems p
JOIN submissions s ON p.id = s.problem_id
GROUP BY p.id, p.title
HAVING COUNT(s.id) > 2
ORDER BY total_submissions DESC;