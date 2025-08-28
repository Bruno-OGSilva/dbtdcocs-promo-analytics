



select
    1
from `customer-promo`.`intermidiate`.`int_sobeys_promo`

where not(avg_price avg_price is null or avg_price >= 0)

