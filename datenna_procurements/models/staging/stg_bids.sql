SELECT
    supplier::VARCHAR AS supplier_name,
    procurement_number::BIGINT AS procurement_number,
    value::VARCHAR AS bid_value_str,
    date_accessed::DATE AS date_accessed,
    source::VARCHAR AS source_id
FROM
   {{ source('raw_data', 'base_bids') }}