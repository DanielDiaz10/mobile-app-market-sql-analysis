-- Mobile App Market Analysis | Daniel Diaz
-- Adapted from ASU graduate SQL coursework, April 2026.
-- MySQL: select the apps_and_crunchbase course database before running.
-- USE apps_and_crunchbase;
-- Queries are read-only. Source database is not included.

-- 1. Look up an individual application.
SELECT *
FROM apps
WHERE name = 'Twitter';

-- 2. Count applications with a non-NULL seller URL.
SELECT COUNT(*) AS app_count
FROM apps
WHERE seller_url IS NOT NULL;

-- 3. Identify the primary categories available in the market.
SELECT DISTINCT category_primary
FROM apps;

-- 4. Calculate the price range and mean price of Finance applications.
SELECT MIN(price) AS min_price,
       AVG(price) AS avg_price,
       MAX(price) AS max_price
FROM apps
WHERE category_primary = 'Finance';

-- 5. Compare mean prices of paid apps by primary category.
SELECT category_primary AS Category,
       AVG(price) AS Mean_Price
FROM apps
WHERE price > 0
GROUP BY category_primary
ORDER BY Mean_Price DESC;

-- 6. Find applications whose names contain a given search term.
SELECT name, price
FROM apps
WHERE name LIKE '%sun%';

-- 7. Examine the distribution of listed application prices.
SELECT price, COUNT(*) AS app_count
FROM apps
GROUP BY price
ORDER BY price DESC;

-- 8. Identify developers active in at least ten primary categories.
SELECT developer_name, developer
FROM apps
GROUP BY developer_name, developer
HAVING COUNT(DISTINCT category_primary) >= 10;

-- 9. Identify duplicate application names.
SELECT name, COUNT(*) AS app_count
FROM apps
GROUP BY name
HAVING COUNT(*) > 1
ORDER BY app_count DESC;

-- 10. Compare the size and average price of categories with at least 100 apps.
-- The assignment explicitly treats a NULL price as zero.
SELECT category_primary,
       COUNT(*) AS app_count,
       ROUND(AVG(IFNULL(price, 0)), 2) AS avg_price
FROM apps
GROUP BY category_primary
HAVING COUNT(*) >= 100
ORDER BY app_count DESC;

-- 11. Examine application name lengths for releases in 2010.
-- CHAR_LENGTH counts characters instead of bytes in MySQL.
SELECT name, release_date,
       CHAR_LENGTH(name) AS name_length,
       CASE WHEN CHAR_LENGTH(name) > 20 THEN 1 ELSE 0 END AS longer_than_20
FROM apps
WHERE YEAR(release_date) = 2010;

-- 12. Rank the five highest-mean-price primary categories with more than 10 apps
-- after excluding missing or negative prices.
SELECT category_primary,
       COUNT(*) AS total_apps,
       AVG(price) AS avg_price
FROM apps
WHERE price >= 0
GROUP BY category_primary
HAVING COUNT(*) > 10
ORDER BY avg_price DESC
LIMIT 5;
