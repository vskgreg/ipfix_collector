-- Monitoring Test 3 : Total Number of IEEE 802.15.4 Frames
SELECT
  $__timeGroup("time", '$__interval') AS "time",
  SUM(thread_frame_count::bigint) AS "Total Thread Frame Count" 
FROM
  ipfix.pmacct_flows
WHERE
  $__timeFilter("time")
GROUP BY 1
ORDER BY 1
