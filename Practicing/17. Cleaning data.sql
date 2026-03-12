-- Data Cleaning
# To fix the issues in raw data so it can be used for visualization

Select * 
from layoffs
;

-- 1. Remove Duplicates if any
-- 2. Standardize the data
-- 3. Null values or blank values
-- 4. Remove any columns


# create a staging table to copy the data from raw table to a new table. 
Create Table layoffs_staging
like layoffs;

#viewing the new table
Select *
from layoffs_staging;

# now insert the values in the new table
Insert layoffs_staging
select *
from layoffs;


-- 1. Remove Duplicates if any
# not easy as we dont have any unique id for an entry in this data

# lets assing a row number based on company, industry, total_laid_off, percentage_laid_off and `date`
Select *,
row_number() over(partition by company, industry, total_laid_off, percentage_laid_off, `date`) as row_num
from layoffs_staging;

# if there is any duplicate then row_num>1. so lets create a CTE and then apply this logic there.
with duplicate_cte as 
(
Select *,
row_number() over(
	partition by company, industry, total_laid_off, percentage_laid_off, `date`) as row_num
from layoffs_staging
)
select *
from duplicate_cte
where row_num >1;

# now as we have our duplicates now let's confirm for a particular instance
Select *
from layoffs_staging
where company ='Oda';

# now we can see that there are 2 Oda named companies and they are similar in parameters and only differ in country and fund_raised_millions.
# hence the companies are not duplicates. so we need to assign row_number based on all instances.
with duplicate_cte as 
(
Select *,
row_number() over(
	partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
from layoffs_staging
)
select *
from duplicate_cte
where row_num >1;

# now as we have our duplicates now let's confirm again for a particular instance saye- casper
Select *
from layoffs_staging
where company ='Casper';

# so we need to remove one of the duplicates and not the both. 
with duplicate_cte as 
(
Select *,
row_number() over(
	partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
from layoffs_staging
)
Delete
from duplicate_cte
where row_num >1;

# the target table in not updatable as originally there was no 'row_num' so we create a table similar to this and then add row_num to it. 
#"right click on layoff_staging>Copy to clipboard>create statement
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
  `row_num` INT #added this line
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


# now we have an empty table
Select *
from layoffs_staging2;

#insert items into this table
Insert into layoffs_staging2
Select *,
row_number() over(
	partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
from layoffs_staging;


# see the duplicates
Select *
from layoffs_staging2
where row_num >1;

# delete the duplicates
delete
from layoffs_staging2
where row_num >1;

# now all the duplicates are gone
Select *
from layoffs_staging2;

-- 2. Standardizing the data - finding issues in data and fixing it

# trim any spaces for comparison
Select company, trim(company)
from layoffs_staging2;

# lock in the trim 
Update layoffs_staging2
set company = trim(company);

# view the industry column
Select distinct industry
from layoffs_staging2
order by 1;

#crypto, cryptocurrency, and crypto currency are all same. so we need to change these.
Select * 
from layoffs_staging2
where industry Like 'crypto%';

# 95% are crypto so we change all to crypto
update layoffs_staging2
set industry ='Crypto'
where industry like 'crypto%';

# view all the column one by one for any new standardization needed
Select distinct country
from layoffs_staging2
order by 1;

# found a problem at "united states" and "united states."
Select distinct country, trim( trailing '.' from country)
from layoffs_staging2
order by 1;

# update the changes
update layoffs_staging2
set country = trim( trailing '.' from country)
where country like 'United States%';

#date is text and we need to change that
select `date`,
str_to_date(`date`, '%m/%d/%Y')
from layoffs_staging2;

# updating date
Update layoffs_staging2
set `date` = str_to_date(`date`, '%m/%d/%Y');

# but date is still in text format, we need to change it to date
Alter table layoffs_staging2
modify column `date` date;


-- 3. Null values or blank values

# lets check if there is any industry that is missing for a company
Select *
from layoffs_staging2
where industry is null
or industry = '';

# lets see if we can populate the data for airbnb
Select *
from layoffs_staging2
where company = 'Airbnb'
;

# we found that Airbnb is a travel industry company. so we try to populate it using join
select t1.industry, t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
    and t1.location = t2.location
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;


#update the table
update layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
set t1.industry =t2.industry
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;

# it is not working let's try to chnage blanks to null and then again try to update it
update layoffs_staging2
set industry = null
where industry ='';

#it worked so moving on. 
# other colums cannot be populated based on similar data hence no longer we can negate null

# check the null values in the total_laid_off column
Select *
from layoffs_staging2
where  total_laid_off is null # = null will not work here
;

# we cannot remove these but if the percentage is also null then there is no point of keeping the data 
Select *
from layoffs_staging2
where  total_laid_off is null 
and percentage_laid_off is null
;

# deleting the rows where both are null
delete 
from layoffs_staging2
where  total_laid_off is null 
and percentage_laid_off is null
;

select *
from layoffs_staging2;


-- 4. Remove any columns

# we don't really need the row_num column so we can remove it. 

alter table layoffs_staging2
drop column row_num;

# here we have or finalized clean data
select *
from layoffs_staging2;
