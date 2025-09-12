
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- tests/assert_single_source_has_one_bid.sql

-- This test identifies procurements marked as 'single source'
-- that do not have exactly one bid.
-- A successful run of this test will return 0 rows.

WITH procurement_bids AS (
    SELECT
        p.procurement_id,
        p.procurement_type
    FROM "procurement"."main"."stg_procurements" p
    JOIN "procurement"."main"."stg_bids" b
        ON p.procurement_number = b.procurement_number AND p.source_id = b.source_id
    WHERE
        p.procurement_type = 'single source announcement'
)

SELECT
    procurement_id,
    COUNT(*) AS number_of_bids
FROM procurement_bids
GROUP BY 1
HAVING COUNT(*) != 1
  
  
      
    ) dbt_internal_test