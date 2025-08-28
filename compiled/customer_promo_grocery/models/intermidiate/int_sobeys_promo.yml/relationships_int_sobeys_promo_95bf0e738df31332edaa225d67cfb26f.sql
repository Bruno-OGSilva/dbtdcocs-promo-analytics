
    
    

with child as (
    select week_end_date as from_field
    from `customer-promo`.`intermidiate`.`int_sobeys_promo`
    where week_end_date is not null
),

parent as (
    select week_end_date as to_field
    from `customer-promo`.`marts`.`calendar`
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


