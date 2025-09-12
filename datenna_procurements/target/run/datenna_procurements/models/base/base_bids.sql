
  
  create view "procurement"."main"."base_bids__dbt_tmp" as (
    
  
    SELECT *
    FROM read_json_auto('../data/bids_12.jsonl', format = 'newline_delimited')
    
      UNION ALL
    
  
    SELECT *
    FROM read_json_auto('../data/bids_34.jsonl', format = 'newline_delimited')
    
      UNION ALL
    
  
    SELECT *
    FROM read_json_auto('../data/bids_56.jsonl', format = 'newline_delimited')
    
  

  );
