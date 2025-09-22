WITH bids AS (
    -- Use our already cleaned-up bids model
    SELECT * FROM {{ ref('bids') }}
),

procurements AS (
    SELECT * FROM {{ ref('stg_procurements') }}
),

-- Anomaly 1: Find procurements with more than one winner
procurements_with_multiple_winners AS (
    SELECT
        procurement_id
    FROM {{ ref('bids') }}
    WHERE is_winning_bid = true
    GROUP BY 1
    HAVING COUNT(*) > 1
),

-- Anomaly 2: Find 'single source announcement' procurements with more than one bidder
single_source_multiple_bidders AS (
    SELECT
        p.procurement_id
    FROM procurements AS p
    INNER JOIN bids AS b
        ON p.procurement_number = b.procurement_number
        AND p.source_id = b.source_id
    WHERE p.procurement_type = 'single source announcement'
    GROUP BY 1
    HAVING COUNT(b.supplier_name) > 1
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
    -- Exclude the bad data from the final table
    AND p.procurement_id NOT IN (
        SELECT procurement_id FROM procurements_with_multiple_winners
        UNION ALL
        SELECT procurement_id FROM single_source_multiple_bidders
    )