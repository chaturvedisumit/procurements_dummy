
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    procurement_id as unique_field,
    count(*) as n_records

from "procurement"."main"."stg_procurements"
where procurement_id is not null
group by procurement_id
having count(*) > 1



  
  
      
    ) dbt_internal_test