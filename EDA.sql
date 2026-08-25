-- ============================================================
-- Global Layoffs Dataset - Exploratory Data Analysis
-- MySQL
-- ============================================================
-- This analysis explores the cleaned layoffs_staging2 table.
-- ============================================================


-- 1. Overall range of layoffs and layoff percentages
SELECT
    MAX(total_laid_off) AS max_total_laid_off,
    MAX(percentage_laid_off) AS max_percentage_laid_off
FROM layoffs_staging2;


-- 2. Companies that laid off 100% of their workforce
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;


-- 3. Companies with the highest total layoffs
SELECT
    company,
    SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY company
ORDER BY total_laid_off DESC;


-- 4. Date range covered by the dataset
SELECT
    MIN(`date`) AS start_date,
    MAX(`date`) AS end_date
FROM layoffs_staging2;


-- 5. Industries with the highest total layoffs
SELECT
    industry,
    SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY industry
ORDER BY total_laid_off DESC;


-- 6. Countries with the highest total layoffs
SELECT
    country,
    SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY country
ORDER BY total_laid_off DESC;


-- 7. Total layoffs by year
SELECT
    YEAR(`date`) AS layoff_year,
    SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY layoff_year DESC;


-- 8. Total layoffs by company stage
SELECT
    stage,
    SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY stage
ORDER BY total_laid_off DESC;


-- 9. Average layoffs by company
SELECT
    company,
    AVG(total_laid_off) AS avg_laid_off
FROM layoffs_staging2
GROUP BY company
ORDER BY avg_laid_off DESC;


-- 10. Monthly layoffs
SELECT
    DATE_FORMAT(`date`, '%Y-%m') AS layoff_month,
    SUM(total_laid_off) AS monthly_layoffs
FROM layoffs_staging2
WHERE `date` IS NOT NULL
GROUP BY layoff_month
ORDER BY layoff_month;


-- 11. Rolling total of layoffs by month
WITH monthly_totals AS (
    SELECT
        DATE_FORMAT(`date`, '%Y-%m') AS layoff_month,
        SUM(total_laid_off) AS monthly_layoffs
    FROM layoffs_staging2
    WHERE `date` IS NOT NULL
    GROUP BY layoff_month
)
SELECT
    layoff_month,
    monthly_layoffs,
    SUM(monthly_layoffs) OVER (
        ORDER BY layoff_month
    ) AS rolling_total
FROM monthly_totals
ORDER BY layoff_month;


-- 12. Total layoffs by company and year
SELECT
    company,
    YEAR(`date`) AS layoff_year,
    SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
WHERE `date` IS NOT NULL
GROUP BY company, YEAR(`date`)
ORDER BY total_laid_off DESC;


-- 13. Top 5 companies by layoffs for each year
WITH company_year AS (
    SELECT
        company,
        YEAR(`date`) AS layoff_year,
        SUM(total_laid_off) AS total_laid_off
    FROM layoffs_staging2
    WHERE `date` IS NOT NULL
    GROUP BY company, YEAR(`date`)
),
company_year_rank AS (
    SELECT
        company,
        layoff_year,
        total_laid_off,
        DENSE_RANK() OVER (
            PARTITION BY layoff_year
            ORDER BY total_laid_off DESC
        ) AS ranking
    FROM company_year
)
SELECT
    company,
    layoff_year,
    total_laid_off,
    ranking
FROM company_year_rank
WHERE ranking <= 5
ORDER BY layoff_year, ranking, company;
