-- Creating our database 
CREATE DATABASE Netflix_DA

USE Netflix_DA


SELECT COUNT(*) AS Total_Rows
FROM dbo.Netflix_Titles        --8804


SELECT TOP 10 *
FROM dbo.Netflix_Titles;


SELECT COUNT(DISTINCT Show_id) AS Unique_Titles
FROM dbo.Netflix_Titles

--Columns Datatypes
EXEC sp_help 'dbo.Netflix_Titles';

--Display the first 10 records
USE Netflix_DA;

SELECT TOP 10 *
FROM dbo.Netflix_Titles;

--Total Number of records
SELECT COUNT(*) AS Total_Records
FROM dbo.Netflix_Titles;

--Find number of unique Netflix titles
SELECT COUNT(DISTINCT Show_id) AS Unique_Titles
FROM dbo.Netflix_Titles;

--Identify available content types
SELECT DISTINCT Type
FROM dbo.Netflix_Titles;

--All TV Show Type
SELECT *
FROM Netflix_Titles
WHERE Type = 'TV Show';

--All Netflix content released after 2020 and In India
SELECT *
FROM Netflix_Titles
WHERE Release_year > 2020 AND Country = 'India'

--The 10 most recently released titles
SELECT TOP 10 *
FROM Netflix_Titles
ORDER BY Release_year DESC;

--How can we categorise Netflix content based on its release year?
SELECT
    Show_id,
    Title,
    Release_year,
    CASE
        WHEN Release_year < 2000 THEN 'Classic'
        WHEN Release_year BETWEEN 2000 AND 2009 THEN 'Early 2000s'
        WHEN Release_year BETWEEN 2010 AND 2019 THEN 'Modern'
        ELSE 'Recent'
    END AS Release_Category
FROM Netflix_Titles;

--Which are the top 10 countries contributing content to Netflix?
WITH CountryCounts AS
(
    SELECT
        Country,
        COUNT(DISTINCT Show_id) AS Total_Titles
    FROM Netflix_Titles
    WHERE Country IS NOT NULL
      AND Country <> 'Not Specified'
    GROUP BY Country
)
SELECT TOP 10 *
FROM CountryCounts
ORDER BY Total_Titles DESC;

--Most common individual genres
SELECT
    TRIM(value) AS Genre,
    COUNT(DISTINCT Show_id) AS Total_Titles
FROM Netflix_Titles
CROSS APPLY STRING_SPLIT(Listed_in, ',')
WHERE Listed_in IS NOT NULL
  AND Listed_in <> 'Not Specified'
GROUP BY TRIM(value)
ORDER BY Total_Titles DESC;

--How many Movies and TV Shows were released in each year?
SELECT
    Release_year,

    COUNT(DISTINCT CASE
        WHEN Type = 'Movie' THEN Show_id
    END) AS Total_Movies,

    COUNT(DISTINCT CASE
        WHEN Type = 'TV Show' THEN Show_id
    END) AS Total_TV_Shows
FROM Netflix_Titles
GROUP BY Release_year
ORDER BY Release_year;