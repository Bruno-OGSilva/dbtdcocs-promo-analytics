

  create or replace view `customer-promo`.`intermidiate`.`int_sobeys_stores`
  OPTIONS()
  as with

sobeys_stores as (
    select * from `customer-promo`.`staging`.`stg_sobeys_stores`
),

discount_banners as (
    select `Discount Banners` as discount_banner
    from `customer-promo`.`raw`.`raw_discount_banners`
),

sobeys_stores_channel as (
    select
        store_name,
        store_id,
        banner,
        province,
        retail_group,
        unique_store_id,
        case
            when banner in (select discount_banner from discount_banners) then 'Discount'
            else 'Conventional'
        end as channel
    from sobeys_stores
)

select * from sobeys_stores_channel;

