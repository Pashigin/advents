-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH message_count as (
  SELECT
  sender_id,
  COUNT(message_id) as m_count,
  sent_at::DATE as m_date,
  DENSE_RANK() OVER(PARTITION BY sent_at::DATE ORDER BY COUNT(message_id) DESC) as rnk
FROM
  npn_messages
GROUP BY
  sender_id,
  sent_at::DATE
)
SELECT
  mc.sender_id,
  nu.user_name,
  mc.m_date
FROM
  message_count mc JOIN npn_users nu 
  ON mc.sender_id = nu.user_id
WHERE
  mc.rnk = 1
ORDER BY
  mc.m_date ASC;
