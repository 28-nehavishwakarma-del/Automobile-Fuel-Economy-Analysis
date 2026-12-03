-- Run after database creation in notebook.
SELECT * FROM vehicles LIMIT 5;

SELECT manufacturer,model,hwy FROM vehicles WHERE hwy >= 30 ORDER BY hwy DESC LIMIT 10;

SELECT model,displ,hwy FROM vehicles WHERE displ BETWEEN 2 AND 4 AND (hwy >= 25 OR cty >= 20) LIMIT 10;

SELECT * FROM class_lookup WHERE class_name IN ('compact','suv') OR class_name LIKE 'm%';

SELECT COUNT(*) AS missing_hwy FROM vehicles WHERE hwy IS NULL;

SELECT COUNT(*) AS total, SUM(hwy) AS sum_mpg, AVG(hwy) AS avg_mpg, MIN(hwy) AS min_mpg, MAX(hwy) AS max_mpg FROM vehicles;

SELECT manufacturer,COUNT(*) AS n,AVG(hwy) AS avg_mpg FROM vehicles GROUP BY manufacturer HAVING COUNT(*) >= 10 ORDER BY avg_mpg DESC;

SELECT c.class_name,COUNT(*) AS n,ROUND(AVG(v.hwy),2) AS avg_mpg FROM vehicles v INNER JOIN class_lookup c ON v.class_id=c.class_id GROUP BY c.class_name ORDER BY avg_mpg DESC;

SELECT c.class_name,COUNT(v.record_id) AS n FROM class_lookup c LEFT JOIN vehicles v ON c.class_id=v.class_id GROUP BY c.class_name;

SELECT CASE WHEN hwy < 20 THEN 'Low' WHEN hwy < 30 THEN 'Medium' ELSE 'High' END AS segment,COUNT(*) AS n,AVG(hwy) AS avg_mpg FROM vehicles GROUP BY segment;

SELECT manufacturer,model,hwy FROM vehicles WHERE hwy > (SELECT AVG(hwy) FROM vehicles) ORDER BY hwy DESC LIMIT 10;

PRAGMA foreign_key_check;
