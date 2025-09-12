
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select procurement_id
from "procurement"."main"."stg_procurements"
where procurement_id is null



  
  
      
    ) dbt_internal_test