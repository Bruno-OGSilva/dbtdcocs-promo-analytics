



select
    1
from `customer-promo`.`intermidiate`.`int_sobeys_promo`

where not(pct_off pct_off is null or (pct_off >= 0 and pct_off <= 1))

