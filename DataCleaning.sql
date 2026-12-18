-- data cleaning 

select *
from layoffs;
-- remove duplicates
-- standardize the data 
-- null values or blank values
-- remove any columns 
drop table if exists layoffs_staging;
create table layoffs_staging
like layoffs;

select * 
 from layoffs;
 
 insert layoffs_staging
 select *
 from layoffs;
 
 
 with duplicate_cte as 
 (
 select *,
 row_number() over( partition by  company,industry,
 total_laid_off, percentage_laid_off, `date`, stage, 
 country, funds_raised_millions,location) as row_num
 from layoffs_staging
 )
 select *
 from duplicate_cte
 where row_num > 1;
 
 select *
 from layoffs_staging
 where company = 'Oda';
 -- by looking at this company we understood that we have to check every row and col
 
 with duplicate_cte as 
 (
 select *,
 row_number() over( partition by  company,industry,
 total_laid_off, percentage_laid_off, `date`, stage, 
 country, funds_raised_millions,location) as row_num
 from layoffs_staging
 )
 delete 
 from duplicate_cte
 where row_num > 1;
 drop table if exists layoffs_staging2;
 CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
-- we bought this table form clicking on layoff_staging and in that by clicking on copy clipboard in that creaate statement
 select *
 from layoffs_staging2;
 insert into layoffs_staging2
 select *,
 row_number() over( partition by  company,industry,
 total_laid_off, percentage_laid_off, `date`, stage, 
 country, funds_raised_millions,location) as row_num
 from layoffs_staging;
 
 SELECT *
FROM layoffs_staging2
WHERE row_num > 1;
 
 
DELETE 
FROM layoffs_staging2
WHERE row_num > 1;

SELECT *
FROM layoffs_staging2
WHERE row_num > 1;

select *
from layoffs_staging2;

-- STANDARDIZING DATA 
SELECT company,TRIM( company)
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET company = trim(company);

select *
from layoffs_staging2
where industry like 'Crypto%';

update layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%';


select distinct industry
from layoffs_staging2;

-- we will check for distict location , country

select distinct country
from layoffs_staging2
order by 1;


SELECT DISTINCT
    country,
    TRIM(TRAILING '.' FROM country) AS cleaned_country
FROM layoffs_staging2
WHERE country LIKE 'United States%'
ORDER BY 1;

update layoffs_staging2
set country = trim(trailing '.' from country);



select `date`
from layoffs_staging2;

update layoffs_staging2
set `date` = str_to_date(`date` , '%m/%d/%Y');

select distinct `date`
from layoffs_staging2;

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

select*
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

UPDATE layoffs_staging2
SET industry = null
WHERE trim (industry )= '';
select *
from layoffs_staging2
where industry is null
or industry = '';

select * 
from layoffs_staging2
where company = 'Airbnb';

select t1.industry,t2.industry
from layoffs_staging2 as t1
join layoffs_staging2 as t2
on t1.company=t2.company
and t1.location= t2.location
where (t1.industry is null
or t1.industry = '')
and t2.industry is not null;


 update layoffs_staging2 t1
join layoffs_staging2 t2
on t1.company = t2.company
set t1.industry = t2.industry 
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;


select *
from layoffs_staging2
where industry is null 
or industry = ''
order by industry;





select*
from layoffs_staging2
where total_laid_off is null 
and percentage_laid_off is null ;

delete 
from  layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null ;

select *
from layoffs_staging2;

alter table layoffs_staging2
drop column row_num;

