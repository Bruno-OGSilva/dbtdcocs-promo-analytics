
    
    

with all_values as (

    select
        channel as value_field,
        count(*) as n_records

    from `customer-promo`.`intermidiate`.`int_sobeys_stores`
    group by channel

)

select *
from all_values
where value_field not in (
    'Discount','Conventional'
)


