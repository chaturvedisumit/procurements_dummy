
    
    

select
    procurement_id as unique_field,
    count(*) as n_records

from "procurement"."main"."stg_procurements"
where procurement_id is not null
group by procurement_id
having count(*) > 1


