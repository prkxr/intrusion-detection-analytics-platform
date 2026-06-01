-- IDS Project Database Schema

CREATE DATABASE IF NOT EXISTS ids_project;
USE ids_project;

-- Fact table: one row per network connection
CREATE TABLE IF NOT EXISTS raw_traffic (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    duration        INT,
    protocol_type   VARCHAR(10),
    service         VARCHAR(20),
    flag            VARCHAR(10),
    src_bytes       BIGINT,
    dst_bytes       BIGINT,
    land            TINYINT,
    wrong_fragment  INT,
    urgent          INT,
    hot             INT,
    num_failed_logins     INT,
    logged_in             TINYINT,
    num_compromised       INT,
    root_shell            TINYINT,
    su_attempted          TINYINT,
    num_root              INT,
    num_file_creations    INT,
    num_shells            INT,
    num_access_files      INT,
    is_host_login         TINYINT,
    is_guest_login        TINYINT,
    `count`               INT,
    srv_count             INT,
    serror_rate           FLOAT,
    srv_serror_rate       FLOAT,
    rerror_rate           FLOAT,
    srv_rerror_rate       FLOAT,
    same_srv_rate         FLOAT,
    diff_srv_rate         FLOAT,
    srv_diff_host_rate    FLOAT,
    dst_host_count        INT,
    dst_host_srv_count    INT,
    dst_host_same_srv_rate       FLOAT,
    dst_host_diff_srv_rate       FLOAT,
    dst_host_same_src_port_rate  FLOAT,
    dst_host_srv_diff_host_rate  FLOAT,
    dst_host_serror_rate         FLOAT,
    dst_host_srv_serror_rate     FLOAT,
    dst_host_rerror_rate         FLOAT,
    dst_host_srv_rerror_rate     FLOAT,
    attack_category  VARCHAR(10),
    is_attack        TINYINT,
    split            VARCHAR(5)
);

-- Predictions table: model outputs linked to raw_traffic
CREATE TABLE IF NOT EXISTS model_predictions (
    pred_id           INT AUTO_INCREMENT PRIMARY KEY,
    traffic_id        INT,
    model_name        VARCHAR(30),
    predicted_label   TINYINT,
    actual_label      TINYINT,
    is_correct        TINYINT,
    FOREIGN KEY (traffic_id) REFERENCES raw_traffic(id)
);

-- Summary table: aggregated stats for dashboard
CREATE TABLE IF NOT EXISTS attack_summary (
    summary_id        INT AUTO_INCREMENT PRIMARY KEY,
    attack_category   VARCHAR(10),
    protocol_type     VARCHAR(10),
    total_count       INT,
    attack_count      INT,
    normal_count      INT,
    attack_pct        FLOAT
);
