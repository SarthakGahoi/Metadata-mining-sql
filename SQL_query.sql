-- Create Database 
CREATE DATABASE netflix_db;


-- Delete If Already Exixts
DROP TABLE IF EXISTS netflix;


-- Create Table
CREATE TABLE netflix(
    show_id VARCHAR(5) PRIMARY KEY,
    type VARCHAR(10),
    title VARCHAR(150),
    director VARCHAR(210),
    casts VARCHAR(1000),
    country VARCHAR(150),
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(10),
    duration VARCHAR(10),
    listed_in VARCHAR(25),
    description VARCHAR(250)
);



-- Alter Table
ALTER TABLE netflix
ALTER COLUMN listed_in TYPE VARCHAR(100)


-- Copy Database from excel (csv) file
COPY netflix (
    show_id,
    type,
    title,
    director,
    casts,
    country,
    date_added,
    release_year,
    rating,
    duration,
    listed_in,
    description
)
FROM 'C:\Projects\Netflix_SQL\netflix_titles.csv'
DELIMITER ','
CSV HEADER;


-- Basic Data Operations
SElECT * FROM netflix
SELECT "show_id" , "type" FROM netflix
LIMIT 100;
SELECT COUNT(*) AS total_count FROM netflix
SELECT DISTINCT "type" FROM netflix 


-- 1 Count the Number of Movies vs TV Shows
SELECT "type",
      COUNT(*)AS total_count
FROM netflix
GROUP BY "type";


-- 2 Find the Most Common Rating for Movies and TV Shows
SELECT 
    type,
    rating,
    cnt AS top_count
FROM (
    SELECT 
        type,
        rating,
        COUNT(*) AS cnt,
        RANK() OVER (
            PARTITION BY type 
            ORDER BY COUNT(*) DESC
        ) AS ranking
    FROM netflix
    GROUP BY type, rating
) AS t1
WHERE ranking = 1;
SELECT type , rating ,
COUNT(*) AS counts 
FROM netflix
GROUP BY 1,2;


-- 3 List All Movies Released in a Specific Year (e.g., 2020)
SELECT *
FROM netflix 
WHERE release_year=2020
AND type='Movie';


-- 4 Find the Top 5 Countries with the Most Content on Netflix
SELECT UNNEST(STRING_TO_ARRAY(country, ',')) AS countriess,
 COUNT(*) AS country_count
    FROM netflix
GROUP BY countriess
ORDER BY country_count DESC
LIMIT 5;


-- 5 Identify the Longest Movie
SELECT *
FROM netflix
WHERE type = 'Movie' AND duration!= 'null'
ORDER BY SPLIT_PART(duration, ' ', 1)::INT DESC;


-- 6. Find Content Added in the Last 5 Years
SELECT * 
FROM netflix 
WHERE 
	TO_DATE(date_added , 'MONTH DD, YYYY') >= CURRENT_DATE - Interval '5 years';


-- 7. Find All Movies/TV Shows by Director 'Rajiv Chilaka'
SELECT directors , title FROM 
(SELECT UNNEST(STRING_TO_ARRAY(director, ',')) AS directors , title
FROM netflix) AS t
WHERE directors='Rajiv Chilaka';


-- 8. List All TV Shows with More Than 5 Seasons
SELECT *  FROM netflix
WHERE type ='TV Show' AND SPLIT_PART(duration , ' ' ,1)::INT  >5
ORDER BY duration DESC ;


 -- 9. Count the Number of Content Items in Each Genre
 SELECT UNNEST(STRING_TO_ARRAY(listed_in , ',')) AS genre , COUNT(*) AS genre_count
 FROM netflix
 GROUP BY genre ;


-- 10. Find each year and the average numbers of content release in India on netflix
SELECT  UNNEST(STRING_TO_ARRAY(country ,',')) AS countries ,
EXTRACT(YEAR FROM TO_DATE(date_added , 'Month DD, YYYY'))AS date,
COUNT(*),
COUNT(*)::numeric/(SELECT COUNT(*) FROM netflix WHERE country='India')::numeric *100 AS avg_per_year
FROM netflix 
WHERE country ='India'
GROUP BY 1,2
ORDER BY date DESC;

 
-- 11. List All Movies that are Documentaries
SELECT * FROM netflix
WHERE listed_in ILIKE '%Documentaries%';


-- 12. Find All Content Without a Director
SELECT * FROM netflix 
WHERE director IS NULL;


-- 13.Find How Many Movies Actor 'Salman Khan' Appeared in the Last 10 Years
SELECT * FROM netflix 
WHERE casts ILIKE '%Salman Khan%' AND
release_year > EXTRACT(YEAR FROM CURRENT_DATE) - 10;


-- 14.Find the Top 10 Actors Who Have Appeared in the Highest Number of Movies Produced in India
SELECT  UNNEST(STRING_TO_ARRAY(casts,',')) AS actors ,
COUNT(*)
FROM netflix
WHERE country='India' 
GROUP BY actors
ORDER BY count DESC
LIMIT 10;


-- 15. Categorize Content Based on the Presence of 'Kill' and 'Violence' Keywords
WITH new_table
AS
(SELECT *,
CASE 
WHEN description ILIKE '%kill%'
or 
description ILIKE '%Violence%' THEN 'R rated'
ELSE 'ANYBODY rated '
END category
FROM netflix)
SELECT category , COUNT(*) AS total
FROM new_table
GROUP BY 1;