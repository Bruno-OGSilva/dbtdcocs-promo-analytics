
    
    

with child as (
    select unique_store_id as from_field
    from `customer-promo`.`staging`.`stg_sobeys_stores`
    where unique_store_id is not null
),

parent as (
    select unique_store_id as to_field
    from `customer-promo`.`staging`.`stg_sobeys_sales`
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


