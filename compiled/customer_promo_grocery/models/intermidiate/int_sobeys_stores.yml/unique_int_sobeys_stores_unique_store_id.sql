
    
    

with dbt_test__target as (

  select unique_store_id as unique_field
  from `customer-promo`.`intermidiate`.`int_sobeys_stores`
  where unique_store_id is not null

)

select
    unique_field,
    count(*) as n_records

from dbt_test__target
group by unique_field
having count(*) > 1


