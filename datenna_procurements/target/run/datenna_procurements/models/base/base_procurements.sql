
  
  create view "procurement"."main"."base_procurements__dbt_tmp" as (
    SELECT
    id,
    type,
    buyer,
    title,
    project_id,
    NULL::VARCHAR AS project_identity, -- Placeholder for source 34's column
    NULL::VARCHAR AS content,          -- Placeholder for source 56's column
    publish_date,
    date_accessed,
    source,
    procurement_number
FROM read_json_auto('../data/procurements_12.jsonl', format = 'newline_delimited')

UNION ALL

SELECT
    id,
    type,
    buyer,
    title,
    NULL::VARCHAR AS project_id,       -- Placeholder for source 12/56's column
    project_identity,
    NULL::VARCHAR AS content,          -- Placeholder for source 56's column
    publish_date,
    date_accessed,
    source,
    procurement_number
FROM read_json_auto('../data/procurements_34.jsonl', format = 'newline_delimited')

UNION ALL

SELECT
    id,
    type,
    buyer,
    title,
    project_id,
    NULL::VARCHAR AS project_identity, -- Placeholder for source 34's column
    content,
    publish_date,
    date_accessed,
    source,
    procurement_number
FROM read_json_auto('../data/procurements_56.jsonl', format = 'newline_delimited')
  );
