
  
  create view "procurement"."main"."stg_bids__dbt_tmp" as (
    SELECT
    supplier::VARCHAR AS supplier_name,
    procurement_number::BIGINT AS procurement_number,
    value::VARCHAR AS bid_value_str,
    date_accessed::DATE AS date_accessed,
    source::VARCHAR AS source_id
FROM
   "procurement"."main"."base_bids"
  );
