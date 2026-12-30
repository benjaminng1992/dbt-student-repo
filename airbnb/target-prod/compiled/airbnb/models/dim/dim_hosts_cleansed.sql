

WITH  __dbt__cte__src_hosts as (
With raw_hosts as 
    (select * from AIRBNB.raw.raw_hosts)

select 
    ID as host_id,
    name as host_name,
    is_superhost,
    created_at,
    updated_at
from raw_hosts
), src_hosts AS (
  SELECT
    *
  FROM
    __dbt__cte__src_hosts
)
SELECT  host_id,
    CASE WHEN host_name IS NULL THEN 'Anonymous' ELSE host_name END AS host_name,
    is_superhost,
    created_at,
    updated_at
FROM
  src_hosts