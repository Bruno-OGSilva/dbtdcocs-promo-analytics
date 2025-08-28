





with validation_errors as (

    select
        retail_group, banner, upc_no, week_index
    from `customer-promo`.`intermidiate`.`int_sobeys_promo`
    group by retail_group, banner, upc_no, week_index
    having count(*) > 1

)

select *
from validation_errors


