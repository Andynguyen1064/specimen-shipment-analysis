SELECT *
FROM supply_chain_data;

RENAME TABLE supply_chain_data
TO specimen_shipments;

SELECT *
FROM specimen_shipments;


ALTER TABLE specimen_shipments RENAME COLUMN `Transaction ID` TO transaction_id;
ALTER TABLE specimen_shipments RENAME COLUMN `Stage` TO stage;
ALTER TABLE specimen_shipments RENAME COLUMN `Entity` TO entity;
ALTER TABLE specimen_shipments RENAME COLUMN `Timestamp` TO event_timestamp;
ALTER TABLE specimen_shipments RENAME COLUMN `RFID ID` TO rfid_id;
ALTER TABLE specimen_shipments RENAME COLUMN `GPS Latitude` TO gps_latitude;
ALTER TABLE specimen_shipments RENAME COLUMN `GPS Longitude` TO gps_longitude;
ALTER TABLE specimen_shipments RENAME COLUMN `Temperature` TO temperature;
ALTER TABLE specimen_shipments RENAME COLUMN `Humidity` TO humidity;
ALTER TABLE specimen_shipments RENAME COLUMN `Route ID` TO route_id;
ALTER TABLE specimen_shipments RENAME COLUMN `Speed` TO speed;
ALTER TABLE specimen_shipments RENAME COLUMN `Delivery Status` TO delivery_status;
ALTER TABLE specimen_shipments RENAME COLUMN `Risk Factor` TO risk_factor;
ALTER TABLE specimen_shipments RENAME COLUMN `Delay Time` TO delay_time;
ALTER TABLE specimen_shipments RENAME COLUMN `Cost` TO cost;
ALTER TABLE specimen_shipments RENAME COLUMN `Disruption Type` TO disruption_type;

SELECT COUNT(*) AS total_rows
FROM specimen_shipments;



-- Cleaning to see any NULL values
SELECT
SUM(CASE WHEN transaction_id IS NULL THEN 1 ELSE 0 END) AS missing_transaction_id,
SUM(CASE WHEN stage IS NULL THEN 1 ELSE 0 END) AS missing_stage,
SUM(CASE WHEN entity IS NULL THEN 1 ELSE 0 END) AS missing_entity,
SUM(CASE WHEN event_timestamp IS NULL THEN 1 ELSE 0 END) AS missing_event_timestamp,
SUM(CASE WHEN rfid_id IS NULL THEN 1 ELSE 0 END) AS missing_rfid_id,
SUM(CASE WHEN gps_latitude IS NULL THEN 1 ELSE 0 END) AS missing_gps_latitude,
SUM(CASE WHEN gps_longitude IS NULL THEN 1 ELSE 0 END) AS missing_gps_longitude,
SUM(CASE WHEN temperature IS NULL THEN 1 ELSE 0 END) AS missing_temperature,
SUM(CASE WHEN humidity IS NULL THEN 1 ELSE 0 END) AS missing_humidity,
SUM(CASE WHEN route_id IS NULL THEN 1 ELSE 0 END) AS missing_route_id,
SUM(CASE WHEN speed IS NULL THEN 1 ELSE 0 END) AS missing_speed,
SUM(CASE WHEN delivery_status IS NULL THEN 1 ELSE 0 END) AS missing_deilvery_status,
SUM(CASE WHEN risk_factor IS NULL THEN 1 ELSE 0 END) AS missing_risk_factor,
SUM(CASE WHEN delay_time IS NULL THEN 1 ELSE 0 END) AS missing_delay_time,
SUM(CASE WHEN cost IS NULL THEN 1 ELSE 0 END) AS missing_cost,
SUM(CASE WHEN disruption_type IS NULL THEN 1 ELSE 0 END) AS missing_disruption_type

FROM specimen_shipments;


-- Finding duplicates
SELECT transaction_id,
COUNT(*) AS duplicate_finder
FROM specimen_shipments
GROUP BY transaction_id
HAVING COUNT(*) > 1
ORDER BY duplicate_finder;


-- Baseline averages
SELECT
ROUND(AVG(temperature),2) AS avg_temperature,
ROUND(AVG(humidity),2) AS avg_humidity,
ROUND(AVG(speed),2) AS avg_speed,
ROUND(AVG(delay_time),2) AS avg_delay_time,
ROUND(AVG(cost),2) AS avg_cost
FROM specimen_shipments;


-- Delay by shipment stage
SELECT stage, 
COUNT(*) AS shipment_count,
ROUND(AVG(delay_time),2) AS avg_delay_time,
ROUND(AVG(cost),2) AS avg_cost
FROM specimen_shipments
GROUP BY stage
ORDER BY avg_delay_time DESC;




-- Delivery status
SELECT
delivery_status,
COUNT(*) AS shipment_count,
ROUND(AVG(delay_time),2) AS avg_delay_time,
ROUND(AVG(cost),2) AS avg_cost
FROM specimen_shipments
GROUP BY delivery_status
ORDER BY shipment_count DESC;




-- Risk factor
SELECT
risk_factor,
COUNT(*) AS shipment_count,
ROUND(AVG(delay_time),2) AS avg_delay_time,
ROUND(AVG(cost),2) AS avg_cost
FROM specimen_shipments
GROUP BY risk_factor
ORDER BY shipment_count DESC;



-- Disruption type
SELECT
disruption_type,
COUNT(*) AS shipment_count,
ROUND(AVG(delay_time),2) AS avg_delay_time,
ROUND(AVG(cost),2) AS avg_cost
FROM specimen_shipments
GROUP BY disruption_type
ORDER BY avg_delay_time DESC;




-- Highest risk entities
SELECT 
entity,
COUNT(*) AS specimen_shipments,
ROUND(AVG(delay_time),2) AS avg_delay_time,
ROUND(AVG(cost),2) AS avg_cost
FROM specimen_shipments
GROUP BY entity
ORDER BY avg_delay_time DESC;



-- Stage by disruption type
SELECT
    stage,
    disruption_type,
    COUNT(*) AS shipment_count,
    ROUND(AVG(delay_time), 2) AS avg_delay_time
FROM specimen_shipments
GROUP BY stage, disruption_type
ORDER BY avg_delay_time DESC;



-- Entity by disruption
SELECT
    CONCAT(entity, ' + ', disruption_type) AS entity_disruption,
    COUNT(*) AS shipment_count,
    ROUND(AVG(delay_time), 2) AS avg_delay_time,
    ROUND(AVG(cost), 2) AS avg_cost
FROM specimen_shipments
GROUP BY entity, disruption_type
ORDER BY avg_delay_time DESC;




-- KPI
SELECT
    COUNT(*) AS total_shipments,
    ROUND(AVG(delay_time), 2) AS avg_delay_time,
    ROUND(AVG(cost), 2) AS avg_cost,
    SUM(CASE WHEN delivery_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_shipments,
    SUM(CASE WHEN delivery_status = 'In Transit' THEN 1 ELSE 0 END) AS in_transit_shipments
FROM specimen_shipments;




