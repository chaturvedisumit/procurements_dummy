
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select procurement_title
from "procurement"."main"."procurements"
where procurement_title is null



  
  
      
    ) dbt_internal_test