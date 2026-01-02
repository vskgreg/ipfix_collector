-- Monitoring Test 5 : Distribution of Traffic by Destination Network ID
SELECT
  thread_dst_net_id AS "ID Réseau Destination",
  SUM(packets) AS "Total Packets" 
FROM
  ipfix.pmacct_flows
WHERE
  $__timeFilter("time")
GROUP BY
  thread_dst_net_id
ORDER BY
  "Total Packets" DESC
LIMIT 10 
