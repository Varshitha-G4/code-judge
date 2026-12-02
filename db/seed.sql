-- -- 1. Dummy User
INSERT INTO users (name)
VALUES ('varshitha_test');

-- 2. Dummy Problem
INSERT INTO problems (title, statement, time_limit_ms, memory_mb)
VALUES (
    'Sum',
    'Given two integers A and B, output their sum A + B.',
    1000,
    256
);

-- 3. Dummy Test Cases (1 sample, 1 hidden)
INSERT INTO test_cases (problem_id, input, expected_output, is_sample)
VALUES
    (1, '2 3', '5', TRUE),
    (1, '10 -4', '6', FALSE);

-- 4. Dummy Submission
INSERT INTO submissions (user_id, problem_id, language, code, status, attempts)
VALUES (
    1,
    1,
    'python',
    E'a, b = map(int, input().split())\nprint(a + b)',
    'queued',
    0
)
RETURNING id, status, created_at;

-- 5. Dummy Result
INSERT INTO results (
    submission_id,
    verdict,
    runtime_ms,
    memory_kb,
    passed_test_cases,
    total_test_cases,
    stdout,
    stderr,
    complexity,
    confidence,
    timings
)
VALUES (
    (SELECT id FROM submissions ORDER BY created_at DESC LIMIT 1),
    'AC',
    24,
    9216,
    2,
    2,
    '5',
    '',
    'O(1)',
    0.95,
    '{"compile_ms": 0, "exec_ms": 24, "total_ms": 31}'::jsonb
)
RETURNING id, submission_id, verdict;

-- Clear existing seed data if re-running (optional)
TRUNCATE TABLE results, submissions, test_cases, problems RESTART IDENTITY CASCADE;

-- 1. Insert the 3 problems
INSERT INTO problems (title, statement, time_limit_ms, memory_mb)
VALUES
(
    'Sum of an Array',
    'Given an integer N followed by N space-separated integers, print the sum of all elements in the array.',
    2000,
    256
),
(
    'Contains Duplicate',
    'Given an integer N followed by N space-separated integers, print True if any value appears at least twice in the array, and False otherwise.',
    2000,
    256
),
(
    'Sort an Array',
    'Given an integer N followed by N space-separated integers, print the integers sorted in non-decreasing order separated by spaces.',
    2000,
    256
);

-- 2. Test cases for Problem 1: Sum of an Array (id = 1)
INSERT INTO test_cases (problem_id, input, expected_output, is_sample)
VALUES
    -- 2 Sample test cases
    (1, E'5\n1 2 3 4 5', '15', TRUE),
    (1, E'3\n-10 20 -5', '5', TRUE),
    -- 3 Hidden test cases
    (1, E'1\n42', '42', FALSE),
    (1, E'4\n0 0 0 0', '0', FALSE),
    (1, E'6\n100000 200000 300000 400000 500000 600000', '2100000', FALSE);

-- 3. Test cases for Problem 2: Contains Duplicate (id = 2)
INSERT INTO test_cases (problem_id, input, expected_output, is_sample)
VALUES
    -- 2 Sample test cases
    (2, E'4\n1 2 3 1', 'True', TRUE),
    (2, E'4\n1 2 3 4', 'False', TRUE),
    -- 3 Hidden test cases
    (2, E'1\n99', 'False', FALSE),
    (2, E'5\n-1 -2 -3 -1 -5', 'True', FALSE),
    (2, E'6\n10 20 30 40 50 60', 'False', FALSE);

-- 4. Test cases for Problem 3: Sort an Array (id = 3)
INSERT INTO test_cases (problem_id, input, expected_output, is_sample)
VALUES
    -- 2 Sample test cases
    (3, E'4\n5 2 3 1', '1 2 3 5', TRUE),
    (3, E'6\n5 1 1 2 0 0', '0 0 1 1 2 5', TRUE),
    -- 3 Hidden test cases
    (3, E'1\n7', '7', FALSE),
    (3, E'5\n-3 -1 -7 4 0', '-7 -3 -1 0 4', FALSE),
    (3, E'5\n9 8 7 6 5', '5 6 7 8 9', FALSE);