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