-- Who should Mai Tadi call first this morning?
-- Filter: only suppliers who can deliver, with quality 4 or more.
-- Sort: earliest arrival first.

SELECT name, phone, arrival_time
FROM suppliers
WHERE can_deliver = 1
  AND quality_rating >= 4
ORDER BY arrival_time;
