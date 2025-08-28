

  create or replace view `customer-promo`.`staging`.`stg_ccl_stores`
  OPTIONS()
  as with

source as (

    select * from `customer-promo`.`raw`.`raw_ccl_stores`

),

renamend as (
    select
        Geography as store_name,
        `Store Number` as store_id,
        `Division Name` as banner,
        'AB' as province,
        retail_group,
        CONCAT(retail_group, '|', `Store Number`) as unique_store_id
    from
        source

)

select * from renamend;

