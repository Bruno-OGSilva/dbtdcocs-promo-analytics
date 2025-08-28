

  create or replace view `customer-promo`.`staging`.`stg_lcl_stores`
  OPTIONS()
  as with

source as (

    select * from `customer-promo`.`raw`.`raw_lcl_stores`

),

renamed as (
    select
        `Store Name` as store_name,
        `Store No` as store_id,
        Division as division,
        case
            when lower(`Store Banner`) = 'nofrills' then 'NoFrills'
            when lower(`Store Banner`) = 'nofrills' then 'NoFrills'
            when lower(`Store Banner`) = 'no name store' then 'no name'
            else `Store Banner`
        end as banner,
        Prv as province,
        retail_group,
        CONCAT(retail_group, '|', `Store No`) as unique_store_id
    from
        source

)

select * from renamed;

