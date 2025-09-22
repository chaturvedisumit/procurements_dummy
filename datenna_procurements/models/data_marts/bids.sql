WITH procurements AS (
    SELECT * FROM {{ ref('stg_procurements') }}
),

bids AS (
    SELECT * FROM {{ ref('stg_bids') }}
)

SELECT
    p.procurement_id,
    b.supplier_name,
    b.procurement_number,
    p.procurement_title,
    CASE
        WHEN p.procurement_type = 'announcement of winning bid' THEN true
        WHEN p.procurement_type = 'single source announcement' THEN true
        ELSE false
    END AS is_winning_bid,
    strptime(p.publish_date_str, '%m/%d/%Y')::DATE AS publish_date,
    LEFT(b.bid_value_str, 1) AS currency,
    {{ clean_bid_value('b.bid_value_str') }} AS bid_amount, 
    p.source_id

FROM
    procurements p
INNER JOIN
    bids b ON p.procurement_number = b.procurement_number AND p.source_id = b.source_id
WHERE
    b.supplier_name IS NOT NULL