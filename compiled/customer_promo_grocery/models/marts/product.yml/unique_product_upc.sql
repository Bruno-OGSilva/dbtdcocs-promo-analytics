
    
    

with dbt_test__target as (

  select upc as unique_field
  from `customer-promo`.`marts`.`product`
  where upc is not null

)

select
    unique_field,
    count(*) as n_records

from dbt_test__target
group by unique_field
having count(*) > 1


