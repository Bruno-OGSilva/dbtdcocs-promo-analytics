
    
    

with child as (
    select upc_no as from_field
    from `customer-promo`.`marts`.`sales`
    where upc_no is not null
),

parent as (
    select upc as to_field
    from `customer-promo`.`marts`.`product`
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


