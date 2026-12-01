DESCRIBE layoffs_staging;
SELECT *
FROM layoffs_staging;
SELECT COUNT(*)
FROM layoffs_staging;
SELECT DISTINCT country 
FROM layoffs_staging;
SHOW TABLES;
SELECT *
FROM layoffs_staging
WHERE company IS NULL;
SELECT
    COUNT(*) AS total_rows,
    COUNT(company) AS available_companies,
    COUNT(*) - COUNT(company) AS missing_companies
FROM layoffs_staging;
USE world_layoffs;

SHOW TABLES;