
  
  create view "procurement"."main"."stg_procurements__dbt_tmp" as (
    SELECT
    id::VARCHAR AS procurement_id,
    type::VARCHAR AS procurement_type,
    buyer::VARCHAR AS buyer_name,
    title::VARCHAR AS procurement_title,
    -- Coalesce the different project ID fields into one column
    COALESCE(project_id, project_identity)::VARCHAR AS project_id,
    publish_date::VARCHAR AS publish_date_str,
    date_accessed::DATE AS date_accessed,
    source::VARCHAR AS source_id,
    procurement_number::BIGINT AS procurement_number
FROM
    "procurement"."main"."base_procurements"
  );
