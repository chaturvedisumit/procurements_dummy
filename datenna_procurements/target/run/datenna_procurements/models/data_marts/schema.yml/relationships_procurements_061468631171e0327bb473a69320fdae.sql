
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select winning_supplier as from_field
    from "procurement"."main"."procurements"
    where winning_supplier is not null
),

parent as (
    select supplier_name as to_field
    from "procurement"."main"."bids"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test