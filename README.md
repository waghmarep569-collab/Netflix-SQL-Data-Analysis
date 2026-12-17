# 🎬 Netflix Movies and TV Shows Data Analysis using SQL

## 📌 Project Overview
This project involves a comprehensive analysis of Netflix's movies and TV shows dataset using **MySQL**. The goal is to extract actionable business insights by solving **15 real-world business problems** covering content distribution, top-performing countries, actor/director trends, and content categorization.

## 🎯 Objectives
- Analyze the distribution of **Movies vs. TV Shows** on Netflix.
- Identify the **most common ratings** across content types.
- Explore country-wise content production and **top contributing nations**.
- Extract insights on **Indian content trends**, top actors, and directors.
- Categorize content based on descriptions using SQL conditional logic (`CASE WHEN`).

## 🛠️ Tools & SQL Concepts Used
- **Database:** MySQL Workbench
- **SQL Techniques:** `CTE (Common Table Expressions)`, `Recursive CTEs` (for splitting comma-separated strings), `Window Functions (RANK)`, `String Functions (SUBSTRING_INDEX, TRIM, LOWER)`, `Date Functions (STR_TO_DATE, DATE_SUB)`, `Subqueries`, `Aggregations (COUNT, GROUP BY)`, and `CASE` statements.

## 📊 Key Business Problems Solved
1. Count the number of Movies vs. TV Shows.
2. Find the most common rating for Movies and TV Shows.
3. List all movies released in a specific year (e.g., 2020).
4. Find the top 5 countries with the most content on Netflix.
5. Identify the longest movie on Netflix.
6. Find content added in the last 5 years.
7. Find all movies/TV shows directed by 'Rajiv Chilaka'.
8. List all TV shows with more than 5 seasons.
9. Count the number of content items in each genre.
10. Find each year and the average percentage of content release in India (Top 5 years).
11. List all movies that are documentaries.
12. Find all content without a director.
13. Find how many movies actor 'Salman Khan' appeared in over the last 10 years.
14. Find the top 10 actors who appeared in the highest number of movies produced in India.
15. Categorize content as 'Bad' or 'Good' based on keywords ('kill', 'violence') in the description.

## 💡 Key Findings & Insights
- **Content Mix:** Movies make up the majority of Netflix's catalog compared to TV Shows.
- **Top Markets:** The United States and India are the leading contributors to Netflix's global library.
- **Content Classification:** Using keyword filtering in descriptions helps segregate family-friendly content from mature/violent themes.

