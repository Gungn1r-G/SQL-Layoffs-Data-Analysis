-- ============================================================
-- Global Layoffs Dataset - Data Cleaning
-- MySQL
-- ============================================================
-- Workflow:
--   1. Create staging tables
--   2. Remove duplicate records
--   3. Standardize text and date fields
--   4. Handle NULL / blank values
--   5. Remove unusable rows and helper columns
-- ============================================================

-- Inspect the raw data
SELECT *
FROM layoffs;


-- ============================================================
-- 1. CREATE A STAGING TABLE
-- ============================================================

CREATE TABLE layoffs_staging
LIKE layoffs;

INSERT INTO layoffs_staging
SELECT *
FROM layoffs;


-- ============================================================
-- 2. REMOVE DUPLICATES
-- ============================================================
-- ROW_NUMBER() numbers rows within groups that share the same
-- values across all business columns. row_num > 1 indicates
-- an additional copy of the same record.

CREATE TABLE layoffs_staging2 (
    company TEXT,
    location TEXT,
    industry TEXT,
    total_laid_off INT DEFAULT NULL,
    percentage_laid_off TEXT,
    `date` TEXT,
    stage TEXT,
    country TEXT,
    funds_raised_millions INT DEFAULT NULL,
    row_num INT
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO layoffs_staging2
SELECT *,
       ROW_NUMBER() OVER (
           PARTITION BY
               company,
               location,
               industry,
               total_laid_off,
               percentage_laid_off,
               `date`,
               stage,
               country,
               funds_raised_millions
       ) AS row_num
FROM layoffs_staging;

DELETE
FROM layoffs_staging2
WHERE row_num > 1;


-- ============================================================
-- 3. STANDARDIZE DATA
-- ============================================================

-- Remove leading/trailing spaces from company names
UPDATE layoffs_staging2
SET company = TRIM(company);

-- Standardize variations of the Crypto industry
UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

-- Remove trailing periods from United States country values
UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';

-- Convert the date field from text to a proper DATE value
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;


-- ============================================================
-- 4. HANDLE NULL AND BLANK VALUES
-- ============================================================

-- Convert blank industry values to NULL
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

-- Populate missing industries when another row for the same
-- company contains a valid industry value
UPDATE layoffs_staging2 AS t1
JOIN layoffs_staging2 AS t2
    ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
  AND t2.industry IS NOT NULL;


-- ============================================================
-- 5. REMOVE UNUSABLE DATA AND HELPER COLUMNS
-- ============================================================

-- Rows with neither layoff count nor layoff percentage provide
-- no useful layoff information for this analysis
DELETE
FROM layoffs_staging2
WHERE total_laid_off IS NULL
  AND percentage_laid_off IS NULL;

-- Remove the helper column used for duplicate detection
ALTER TABLE layoffs_staging2
DROP COLUMN row_num;


-- ============================================================
-- FINAL CLEANED DATASET
-- ============================================================

SELECT *
FROM layoffs_staging2;
