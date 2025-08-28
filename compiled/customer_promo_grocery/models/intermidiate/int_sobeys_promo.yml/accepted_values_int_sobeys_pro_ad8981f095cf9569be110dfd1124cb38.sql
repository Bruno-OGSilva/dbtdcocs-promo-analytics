
    
    

with all_values as (

    select
        pct_off_bucket as value_field,
        count(*) as n_records

    from `customer-promo`.`intermidiate`.`int_sobeys_promo`
    group by pct_off_bucket

)

select *
from all_values
where value_field not in (
    'Regular','5-10%','10-20%','20%+'
)


