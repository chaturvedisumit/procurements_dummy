
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select date_accessed
from "procurement"."main"."stg_procurements"
where date_accessed is null



  
  
      
    ) dbt_internal_test