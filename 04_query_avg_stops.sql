-- Query to show the average stops per day for each region over the past 3 months

SELECT 
    r.region_name,
    r.region_id,
    ROUND(AVG(s.num_stops), 2) AS avg_stops_per_day,
    COUNT(DISTINCT s.stop_date) AS total_days,
    COUNT(*) AS total_records
FROM regions r
JOIN sites st ON r.region_id = st.region_id
JOIN stops s ON st.site_id = s.site_id
WHERE s.stop_date >= DATE('now', '-3 months')
GROUP BY r.region_id, r.region_name
ORDER BY avg_stops_per_day DESC;