
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select procurement_number
from "procurement"."main"."stg_bids"
where procurement_number is null



  
  
      
    ) dbt_internal_test