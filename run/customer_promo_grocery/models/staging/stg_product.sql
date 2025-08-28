

  create or replace view `customer-promo`.`staging`.`stg_product`
  OPTIONS()
  as with

source as (

    select * from `customer-promo`.`raw`.`raw_product_mf`

),

renamend as (
    select
        product,
        upc,
        CAST(upc as int) as upc_int,
        vendor,
        brand,
        category,
        subcategory,
        item_size,
        item_unit,
        pack_qty
    from
        source

)

select * from renamend;

