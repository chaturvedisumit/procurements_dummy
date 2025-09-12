
  
    
    

    create  table
      "procurement"."main"."bids__dbt_tmp"
  
    as (
      WITH procurements AS (
    SELECT * FROM "procurement"."main"."stg_procurements"
),

bids AS (
    SELECT * FROM "procurement"."main"."stg_bids"
)

SELECT
    p.procurement_id,
    b.supplier_name,
    p.procurement_title,
    CASE
        WHEN p.procurement_type = 'announcement of winning bid' THEN true
        ELSE false
    END AS is_winning_bid,
    strptime(p.publish_date_str, '%m/%d/%Y')::DATE AS publish_date,
    LEFT(b.bid_value_str, 1) AS currency,
    
  TRY_CAST(regexp_replace(b.bid_value_str, '[^0-9.]', '', 'g') AS DECIMAL(18, 2))
 AS bid_amount, 
    p.source_id

FROM
    procurements p
INNER JOIN
    bids b ON p.procurement_number = b.procurement_number AND p.source_id = b.source_id
WHERE
    b.supplier_name IS NOT NULL
    );
  
  