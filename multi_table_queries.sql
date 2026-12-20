-- Mobile App Market & Company Analysis | Daniel Diaz
-- Adapted from ASU graduate SQL coursework, April 2026.
-- MySQL: select the apps_and_crunchbase course database before running.
-- USE apps_and_crunchbase;
-- Queries are read-only. Source database is not included.

-- 1. Retrieve applications that have matching review records.
SELECT a.id, a.name, r.rating_count, r.average_rating
FROM apps AS a
INNER JOIN app_reviews AS r ON a.id = r.id;

-- 2. Find calculator-related app names, keeping apps without review records.
SELECT a.id, a.name, r.rating_count, r.average_rating
FROM apps AS a
LEFT JOIN app_reviews AS r ON a.id = r.id
WHERE a.name LIKE 'Calc%';

-- 3. Translate primary category codes into human-readable names.
SELECT a.id, a.name,
       a.category_primary AS primary_category_code,
       c.category_name AS primary_category_name
FROM apps AS a
LEFT JOIN categories AS c ON a.category_primary = c.category;

-- 4. Count distinct apps assigned to each category, including non-primary
-- assignments and categories with no apps.
SELECT c.category_name, COUNT(DISTINCT ac.id) AS app_count
FROM categories AS c
LEFT JOIN app_categories AS ac ON c.category = ac.category
GROUP BY c.category, c.category_name
ORDER BY app_count DESC, c.category_name ASC;

-- 5. Examine ranked apps and their available review metrics.
SELECT a.id, a.name, t.list, t.idx, r.average_rating, r.rating_count
FROM top300 AS t
INNER JOIN apps AS a ON t.id = a.id
LEFT JOIN app_reviews AS r ON a.id = r.id;

-- 6. Rank companies with funding records by their total recorded funding.
-- The amount field is aggregated as provided; compare currencies only
-- if the course database documents a common currency or conversion.
SELECT c.company_id, c.name, c.city, c.state,
       SUM(f.amount) AS total_funding
FROM company AS c
INNER JOIN funding AS f ON c.company_id = f.company
GROUP BY c.company_id, c.name, c.city, c.state
ORDER BY total_funding DESC;
