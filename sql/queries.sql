-- IDS Project — Analytical Queries
-- Run these against ids_project database after loading data

USE ids_project;

-- 1. Attack rate by protocol
SELECT 
    protocol_type,
    COUNT(*)                                        AS total_connections,
    SUM(is_attack)                                  AS total_attacks,
    ROUND(SUM(is_attack) / COUNT(*) * 100, 1)       AS attack_pct
FROM raw_traffic
GROUP BY protocol_type
ORDER BY attack_pct DESC;

-- 2. Top 10 most attacked services
SELECT 
    service,
    COUNT(*)                                        AS total_connections,
    SUM(is_attack)                                  AS attack_count,
    ROUND(SUM(is_attack) / COUNT(*) * 100, 1)       AS attack_pct
FROM raw_traffic
WHERE is_attack = 1
GROUP BY service
ORDER BY attack_count DESC
LIMIT 10;

-- 3. DoS vs normal traffic — byte comparison
SELECT 
    attack_category,
    ROUND(AVG(src_bytes), 2)                        AS avg_src_bytes,
    ROUND(AVG(dst_bytes), 2)                        AS avg_dst_bytes,
    ROUND(AVG(duration), 2)                         AS avg_duration,
    COUNT(*)                                        AS sample_count
FROM raw_traffic
WHERE attack_category IN ('normal', 'DoS', 'Probe', 'R2L', 'U2R')
GROUP BY attack_category
ORDER BY avg_src_bytes DESC;

-- 4. Flag distribution by attack category
SELECT 
    flag,
    attack_category,
    COUNT(*)                                        AS connection_count,
    ROUND(COUNT(*) / SUM(COUNT(*)) OVER 
        (PARTITION BY flag) * 100, 1)               AS pct_within_flag
FROM raw_traffic
GROUP BY flag, attack_category
ORDER BY flag, connection_count DESC;

-- 5. Model performance from predictions table
SELECT 
    model_name,
    COUNT(*)                                        AS total_predictions,
    SUM(is_correct)                                 AS correct_predictions,
    ROUND(SUM(is_correct) / COUNT(*) * 100, 2)      AS accuracy_pct,
    SUM(CASE WHEN predicted_label = 1 
             AND actual_label = 0 THEN 1 ELSE 0 END) AS false_positives,
    SUM(CASE WHEN predicted_label = 0 
             AND actual_label = 1 THEN 1 ELSE 0 END) AS false_negatives
FROM model_predictions
GROUP BY model_name
ORDER BY accuracy_pct DESC;

-- 6. Per attack category detection by model
SELECT 
    mp.model_name,
    rt.attack_category,
    COUNT(*)                                        AS total,
    SUM(mp.is_correct)                              AS correct,
    ROUND(SUM(mp.is_correct) / COUNT(*) * 100, 1)  AS accuracy_pct
FROM model_predictions mp
JOIN raw_traffic rt ON mp.traffic_id = rt.id
GROUP BY mp.model_name, rt.attack_category
ORDER BY mp.model_name, accuracy_pct DESC;

-- 7. Hourly attack pattern (connection count proxy)
SELECT 
    attack_category,
    protocol_type,
    ROUND(AVG(src_bytes))                           AS avg_src_bytes,
    ROUND(AVG(dst_bytes))                           AS avg_dst_bytes,
    ROUND(AVG(serror_rate), 3)                      AS avg_serror_rate,
    ROUND(AVG(same_srv_rate), 3)                    AS avg_same_srv_rate
FROM raw_traffic
GROUP BY attack_category, protocol_type
ORDER BY attack_category, avg_src_bytes DESC;
