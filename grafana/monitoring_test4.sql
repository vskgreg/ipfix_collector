-- Monitoring Test 4 : Evolution of the Traffic Exchanged Between the Thread Network and the Infrastructure Network 
SELECT
  $__timeGroup("time", '$__interval') AS "time",
  SUM(
    CASE
      WHEN 
        (thread_src_net_id::int = 3 AND thread_dst_net_id::int = 1) 
        OR 
        (thread_src_net_id::int = 1 AND thread_dst_net_id::int = 3)
      THEN packets 
      ELSE 0 
    END
  ) AS "Paquets entre Net ID 1 et 3"
FROM
  ipfix.pmacct_flows
WHERE
  $__timeFilter("time")
GROUP BY 1
ORDER BY 1
