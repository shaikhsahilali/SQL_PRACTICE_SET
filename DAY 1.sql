use project_movie_database;

SELECT * from directors;

SELECT count(name) as no FROM directors
WHERE name like"a";

SELECT * FROM directors
WHERE uid='7';

SELECT gender, COUNT(*) AS gendercount
FROM directors
GROUP BY gender Desc
HAVING COUNT(*) > 1; -- Only show categories with more than 5 products
