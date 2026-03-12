-- Exploratory data analysis

Select *
from layoffs_staging2
;

# let's just being curious check what was the max layoff in a day
Select max(total_laid_off), max(percentage_laid_off)
from layoffs_staging2
;

# company where percentage layoff is 1. i.e. whole company is laidoff
Select *
from layoffs_staging2
where percentage_laid_off =1
;


# along with 1 percent lets order it in the highest laid_off
Select *
from layoffs_staging2
where percentage_laid_off =1
order by total_laid_off desc
;

# how about funds 
Select *
from layoffs_staging2
where percentage_laid_off =1
order by funds_raised_millions desc
;


# company that laid off the most in total in descending order
Select company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc
;

# date range
select min(`date`), max(`date`)
from layoffs_staging2
;

# which industry laid off the most in desc order
Select industry, sum(total_laid_off)
from layoffs_staging2
group by industry
order by 2 desc
;

# which country laid off the most in desc order
Select country, sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 desc
;

# on which date the most frequent lay off
Select `date`, sum(total_laid_off)
from layoffs_staging2
group by `date`
order by 1 desc
;

# in which year the most frequent lay off
Select year(`date`), sum(total_laid_off)
from layoffs_staging2
group by year(`date`)
order by 1 desc
;

# in which stage the most frequent lay off
Select stage, sum(total_laid_off)
from layoffs_staging2
group by stage
order by 2 desc
;

# month specific layoffs
select substring(`date`, 1,7) as `Month`, sum(total_laid_off)
from layoffs_staging2
where substring(`date`, 1,7) is not null
group by `month`
order by 1 asc
;

# rolling total of the layoffs in each month
with Rolling_total as 
(
select substring(`date`, 1,7) as `Month`, sum(total_laid_off) as total_off
from layoffs_staging2
where substring(`date`, 1,7) is not null
group by `month`
order by 1 asc
)
select `month`,total_off, sum(total_off) over (order by`month`) as rolling_total
from Rolling_total;


# company that laid off according to year
Select company, year(`date`),  sum(total_laid_off)
from layoffs_staging2
group by company, year(`date`)
order by company asc
;

# 
with Company_year(company, years,total_laid_off) as
(
Select company, year(`date`),  sum(total_laid_off)
from layoffs_staging2
group by company, year(`date`)
)
Select *
from Company_year;


# 
with Company_year(company, years,total_laid_off) as
(
Select company, year(`date`),  sum(total_laid_off)
from layoffs_staging2
group by company, year(`date`)
), company_year_rank as
(
Select *, dense_rank() over(partition by years order by total_laid_off desc) as ranking
from Company_year
where years is not null
)
select *
from company_year_rank
where ranking <=5
;