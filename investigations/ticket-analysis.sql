CREATE TEMP TABLE tickets(id int PRIMARY KEY, account_id int, created_at timestamp, resolved_at timestamp, category text);
INSERT INTO tickets VALUES (1,10,'2026-01-01 09:00','2026-01-01 11:00','auth'),(2,10,'2026-01-02 09:00',NULL,'auth'),(3,20,'2026-01-02 10:00','2026-01-02 13:00','billing');
-- Identify recurring issues and unresolved work.
SELECT account_id,category,COUNT(*) AS cases,COUNT(*) FILTER (WHERE resolved_at IS NULL) AS open_cases FROM tickets GROUP BY account_id,category HAVING COUNT(*)>1;
-- Expected: account 10, auth, 2 cases, 1 open.
SELECT category,AVG(EXTRACT(EPOCH FROM (resolved_at-created_at))/3600) AS mean_resolution_hours FROM tickets WHERE resolved_at IS NOT NULL GROUP BY category;
-- Expected: auth 2, billing 3.