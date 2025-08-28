
  
    

    create or replace table `customer-promo`.`marts`.`promo`
      
    partition by week_end_date
    cluster by retail_group, banner, upc_no

    
    OPTIONS()
    as (
      

-- Reprocess a rolling window each incremental run so pct_off windows stay correct
with cutoff as (
  select date_sub(max(week_end_date), interval 16 week) as cutoff_date
  from `customer-promo`.`marts`.`calendar`
),

ccl as (
  select
    retail_group, banner, upc_no, product, week_end_date, week_index,
    dollar_sales, unit_sales, avg_price, max_price_14w, pct_off, pct_off_bucket, is_promo_week
  from `customer-promo`.`intermidiate`.`int_ccl_promo`
  
),

fcl as (
  select
    retail_group, banner, upc_no, product, week_end_date, week_index,
    dollar_sales, unit_sales, avg_price, max_price_14w, pct_off, pct_off_bucket, is_promo_week
  from `customer-promo`.`intermidiate`.`int_fcl_promo`
  
),

lcl as (
  select
    retail_group, banner, upc_no, product, week_end_date, week_index,
    dollar_sales, unit_sales, avg_price, max_price_14w, pct_off, pct_off_bucket, is_promo_week
  from `customer-promo`.`intermidiate`.`int_lcl_promo`
  
),

metro as (
  select
    retail_group, banner, upc_no, product, week_end_date, week_index,
    dollar_sales, unit_sales, avg_price, max_price_14w, pct_off, pct_off_bucket, is_promo_week
  from `customer-promo`.`intermidiate`.`int_metro_promo`
  
),

pfg as (
  select
    retail_group, banner, upc_no, product, week_end_date, week_index,
    dollar_sales, unit_sales, avg_price, max_price_14w, pct_off, pct_off_bucket, is_promo_week
  from `customer-promo`.`intermidiate`.`int_pfg_promo`
  
),

sobeys as (
  select
    retail_group, banner, upc_no, product, week_end_date, week_index,
    dollar_sales, unit_sales, avg_price, max_price_14w, pct_off, pct_off_bucket, is_promo_week
  from `customer-promo`.`intermidiate`.`int_sobeys_promo`
  
)

select * from ccl
union all
select * from fcl
union all
select * from lcl
union all
select * from metro
union all
select * from pfg
union all
select * from sobeys
    );
  