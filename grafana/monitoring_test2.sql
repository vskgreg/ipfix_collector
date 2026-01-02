-- Monitoring Test 2 : Evolution of the Thread Network Traffic
SELECT
  $__timeGroup("time", '$__interval') AS "time",
  SUM(CASE WHEN thread_src_net_id::int = 1 OR thread_dst_net_id::int = 1 THEN packets ELSE 0 END) AS "Paquets (Net ID 1)"
FROM
  ipfix.pmacct_flows
WHERE
  $__timeFilter("time")
GROUP BY 1
ORDER BY 1
