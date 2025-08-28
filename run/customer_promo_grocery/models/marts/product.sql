
  
    

    create or replace table `customer-promo`.`marts`.`product`
      
    
    

    
    OPTIONS()
    as (
      with product as (
    select * from `customer-promo`.`staging`.`stg_product`
)

select * from product
    );
  