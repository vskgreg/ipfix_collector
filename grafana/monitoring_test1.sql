-- Monitoring Test 1 : Total Number of Packets
SELECT
  $__timeGroup("time", '$__interval') AS "time",
  SUM(packets) AS "Total Packets"
FROM
  ipfix.pmacct_flows
WHERE
  $__timeFilter("time")
GROUP BY 1
ORDER BY 1
