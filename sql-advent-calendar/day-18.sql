-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH first_last_dates AS (
    SELECT
        subject,
        MIN(quiz_date) AS first_date,
        MAX(quiz_date) AS last_date
    FROM daily_quiz_scores
    GROUP BY subject
)
SELECT
    d.subject,
    f.score AS first_score,
    l.score AS last_score
FROM first_last_dates d
JOIN daily_quiz_scores f 
    ON f.subject = d.subject AND f.quiz_date = d.first_date
JOIN daily_quiz_scores l 
    ON l.subject = d.subject AND l.quiz_date = d.last_date;
