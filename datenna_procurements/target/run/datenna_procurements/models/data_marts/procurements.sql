
  
    
    

    create  table
      "procurement"."main"."procurements__dbt_tmp"
  
    as (
      WITH bids AS (
    -- Use our already cleaned-up bids model
    SELECT * FROM "procurement"."main"."bids"
),

procurements AS (
    SELECT * FROM "procurement"."main"."stg_procurements"
),

procurements_with_multiple_winners AS (
    SELECT
        procurement_id
    FROM "procurement"."main"."bids"
    WHERE is_winning_bid = true -- Because we corrected the logic to include single source
    GROUP BY 1
    HAVING COUNT(*) > 1
),

bid_aggregates AS (
    -- Calculate bid metrics for each procurement
    SELECT
        procurement_id,
        COUNT(supplier_name) AS number_of_bids,
        -- Find the winning supplier and their bid value
        MAX(CASE WHEN is_winning_bid THEN supplier_name ELSE NULL END) AS winning_supplier,
        MAX(CASE WHEN is_winning_bid THEN bid_amount ELSE NULL END) AS winning_bid_value
    FROM
        bids
    GROUP BY
        1
)

SELECT
    p.procurement_id,
    regexp_replace(p.procurement_title, '^[0-9]+-[0-9]+\s*-\s*', '') AS procurement_title,
    p.buyer_name,
    strptime(p.publish_date_str, '%m/%d/%Y')::DATE AS publish_date,
    agg.number_of_bids,
    agg.winning_supplier,
    agg.winning_bid_value
FROM
    procurements p
LEFT JOIN
    bid_aggregates agg ON p.procurement_id = agg.procurement_id
WHERE
    p.procurement_title IS NOT NULL
    -- Add this filter to exclude the bad data from the final table
    AND p.procurement_id NOT IN (SELECT procurement_id FROM procurements_with_multiple_winners)
    );
  
  