CREATE DATABASE IF NOT EXISTS netflix_db;
USE netflix_db;
CREATE TABLE netflix (
    show_id      VARCHAR(10) PRIMARY KEY,
    type         VARCHAR(15),
    title        VARCHAR(250),
    director     VARCHAR(550),
    casts        VARCHAR(1050),
    country      VARCHAR(550),
    date_added   VARCHAR(55),
    release_year INT,
    rating       VARCHAR(15),
    duration     VARCHAR(25),
    listed_in    VARCHAR(250),
    description  VARCHAR(550)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/netflix_titles.csv'
INTO TABLE netflix
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Netflix Data Analysis using SQL
-- Solutions of 15 business problems
-- Q1. Count the number of Movies vs TV Show
SELECT 
    type,                        
    COUNT(*) AS total_content   
FROM netflix
GROUP BY type;


---- Q2 Find the most common rating for movies and TV shows

SELECT 
    type, 
    rating AS most_frequent_rating
FROM (
    SELECT 
        type,
        rating,
        COUNT(*) AS rating_count,
        RANK() OVER(PARTITION BY type ORDER BY COUNT(*) DESC) AS ranking
    FROM netflix
    GROUP BY type, rating
) AS ranked_table
WHERE ranking = 1;

---- Q3 List all movies released in a specific year (e.g., 2020)

SELECT 
    show_id,         
    title,           
    director,        
    release_year     
FROM netflix
WHERE 
    type = 'Movie'           
    AND release_year = 2020; 
    
  ---- Q4 Find the top 5 countries with the most content on Netflix

WITH RECURSIVE split_countries AS (
    SELECT 
        show_id,
        TRIM(SUBSTRING_INDEX(country, ',', 1)) AS new_country,
       
        IF(LOCATE(',', country) > 0, SUBSTRING(country, LOCATE(',', country) + 1), '') AS remaining_countries
    FROM netflix
    WHERE country IS NOT NULL AND country != ''
    UNION ALL
    SELECT 
        show_id,
        TRIM(SUBSTRING_INDEX(remaining_countries, ',', 1)) AS new_country,
        IF(LOCATE(',', remaining_countries) > 0, SUBSTRING(remaining_countries, LOCATE(',', remaining_countries) + 1), '')
    FROM split_countries
    WHERE remaining_countries != ''
)

SELECT 
    new_country AS country,             
    COUNT(show_id) AS total_content     
FROM split_countries
WHERE new_country != ''                 
GROUP BY new_country                    
ORDER BY total_content DESC            
LIMIT 5;                               
    
--- Q5. Identify the longest movie

   
SELECT 
    title,                                                        
    duration,                                                     
    CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) AS minutes 
FROM netflix
WHERE 
    type = 'Movie'                       
    AND duration IS NOT NULL             
ORDER BY minutes DESC                    
LIMIT 1;                                

---- Q6. Find content added in the last 5 years


SELECT 
    show_id,
    type,
    title,
    date_added
FROM netflix
WHERE 
    STR_TO_DATE(TRIM(date_added), '%M %d, %Y') >= (
	SELECT DATE_SUB(MAX(STR_TO_DATE(TRIM(date_added), '%M %d, %Y')), INTERVAL 5 YEAR)
        FROM netflix
    );
    
    --- Q7. Find all the movies/TV shows by director 'Rajiv Chilaka'!

   
SELECT 
    show_id,
    type,
    title,
    director,
    release_year
FROM netflix
WHERE 
    director LIKE '%Rajiv Chilaka%';

  --- Q8. List all TV shows with more than 5 seasons


SELECT 
    show_id,
    title,
    duration,
    CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) AS total_seasons
FROM netflix
WHERE 
    type = 'TV Show'                                        
    AND CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) > 5 
ORDER BY total_seasons DESC;                                

---- Q9. Count the number of content items in each genre


WITH RECURSIVE split_genres AS (
    SELECT 
        show_id,
        TRIM(SUBSTRING_INDEX(listed_in, ',', 1)) AS genre,
        IF(LOCATE(',', listed_in) > 0, SUBSTRING(listed_in, LOCATE(',', listed_in) + 1), '') AS remaining_genres
    FROM netflix
    WHERE listed_in IS NOT NULL AND listed_in != ''

    UNION ALL
    SELECT 
        show_id,
        TRIM(SUBSTRING_INDEX(remaining_genres, ',', 1)) AS genre,
        IF(LOCATE(',', remaining_genres) > 0, SUBSTRING(remaining_genres, LOCATE(',', remaining_genres) + 1), '')
    FROM split_genres
    WHERE remaining_genres != ''
)

SELECT 
    genre,                              
    COUNT(show_id) AS total_content    
FROM split_genres
WHERE genre != ''                       
GROUP BY genre                          
ORDER BY total_content DESC;           

--- Q10Find each year and the average numbers of content release in India on netflix. 
--- return top 5 year with highest avg content release!

SELECT 
    YEAR(STR_TO_DATE(TRIM(date_added), '%M %d, %Y')) AS added_year, 
    COUNT(show_id) AS total_release,
    ROUND(
        (COUNT(show_id) / (SELECT COUNT(*) FROM netflix WHERE country LIKE '%India%')) * 100, 
        2
    ) AS avg_release_percentage
FROM netflix
WHERE 
    country LIKE '%India%' 
    AND date_added IS NOT NULL 
    AND date_added != ''
GROUP BY YEAR(STR_TO_DATE(TRIM(date_added), '%M %d, %Y'))
ORDER BY total_release DESC
LIMIT 5;

--- Q11. List all movies that are documentaries


SELECT 
    show_id,
    title,
    director,
    release_year,
    listed_in
FROM netflix
WHERE 
    type = 'Movie'                         
    AND listed_in LIKE '%Documentaries%'; 
    
---- Q12. Find all content without a director

SELECT 
    show_id,
    type,
    title,
    director,
    release_year
FROM netflix
WHERE 
    director IS NULL            
    OR TRIM(director) = '';     

--- Q13. Find how many movies actor 'Salman Khan' appeared in last 10 years!

SELECT 
    show_id,
    title,
    casts,
    release_year
FROM netflix
WHERE 
    type = 'Movie'                                              
    AND casts LIKE '%Salman Khan%'                              
    AND release_year >= YEAR(CURDATE()) - 10;                  

--- Q14  Find the top 10 actors who have appeared in the highest number of movies produced in India.

WITH RECURSIVE split_actors AS (
    SELECT 
        show_id,
        TRIM(SUBSTRING_INDEX(casts, ',', 1)) AS actor,
        IF(LOCATE(',', casts) > 0, SUBSTRING(casts, LOCATE(',', casts) + 1), '') AS remaining_casts
    FROM netflix
    WHERE 
        type = 'Movie'                 
        AND country LIKE '%India%'    
        AND casts IS NOT NULL 
        AND casts != ''
    UNION ALL
    SELECT 
        show_id,
        TRIM(SUBSTRING_INDEX(remaining_casts, ',', 1)) AS actor,
        IF(LOCATE(',', remaining_casts) > 0, SUBSTRING(remaining_casts, LOCATE(',', remaining_casts) + 1), '')
    FROM split_actors
    WHERE remaining_casts != ''
)
SELECT 
    actor,                             
    COUNT(show_id) AS total_movies      
FROM split_actors
WHERE actor != ''                       
GROUP BY actor                         
ORDER BY total_movies DESC             
LIMIT 10;                              

--- Q15Categorize the content based on the presence of the keywords 'kill' and 'violence' in 
-- the description field. Label content containing these keywords as 'Bad' and all other 
-- content as 'Good'. Count how many items fall into each category. ---

WITH categorized_content AS (
    SELECT 
        show_id,
        type,
        title,
        description,
        CASE 
            WHEN LOWER(description) LIKE '%kill%' 
              OR LOWER(description) LIKE '%violence%' THEN 'Bad_Content'
            ELSE 'Good_Content'
        END AS category
    FROM netflix
)
SELECT 
    category,                           
    COUNT(*) AS total_content           
FROM categorized_content
GROUP BY category;                      


