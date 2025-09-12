
    
    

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


