-- SQL Advent Calendar - Day 3
-- Title: The Grinch's Best Pranks Per Target
-- Difficulty: hard
--
-- Question:
-- The Grinch has brainstormed a ton of pranks for Whoville, but he only wants to keep the top prank per target, with the highest evilness score. Return the most evil prank for each target. If two pranks have the same evilness, the more recently brainstormed wins.
--
-- The Grinch has brainstormed a ton of pranks for Whoville, but he only wants to keep the top prank per target, with the highest evilness score. Return the most evil prank for each target. If two pranks have the same evilness, the more recently brainstormed wins.
--

-- Table Schema:
-- Table: grinch_prank_ideas
--   prank_id: INTEGER
--   target_name: VARCHAR
--   prank_description: VARCHAR
--   evilness_score: INTEGER
--   created_at: TIMESTAMP
--

-- My Solution:

WITH top_pranks as (
  SELECT 
    prank_id,
    DENSE_RANK() OVER(PARTITION BY target_name ORDER BY evilness_score DESC, created_at DESC) as evilness
FROM
  grinch_prank_ideas)
  
SELECT
  gp.target_name,
  gp.prank_description,
  gp.evilness_score
FROM
  grinch_prank_ideas gp JOIN top_pranks tp
  USING (prank_id)
WHERE
  tp.evilness = 1;
