-- 1. Create a databaseCREATE DATABASE SmartCityEnergyDB;
USE SmartCityEnergyDB;

-- sample data insert into
CREATE TABLE SmartCityEnergy (
    MeterID VARCHAR(20) PRIMARY KEY,
    Zone VARCHAR(30),
    ConsumerType VARCHAR(30),
    Date DATE,
    EnergyConsumed_kWh DECIMAL(10,2),
    PeakUsage_kWh DECIMAL(10,2),
    OutageMinutes INT,
    MeterStatus VARCHAR(20),
    TariffRate DECIMAL(6,2)
);

-- 2. Create the table Run this query:
SELECT * FROM SmartCityEnergy;

SELECT COUNT(*) AS Total_Records
FROM SmartCityEnergy;

SELECT DISTINCT Zone
FROM SmartCityEnergy;

SELECT DISTINCT ConsumerType
FROM SmartCityEnergy;

SELECT MeterStatus, COUNT(*) AS Total_Meters
FROM SmartCityEnergy
GROUP BY MeterStatus;

SELECT
    Zone,
    Date,
    SUM(EnergyConsumed_kWh) AS Total_Consumption,
    AVG(EnergyConsumed_kWh) AS Average_Consumption
FROM SmartCityEnergy
GROUP BY Zone, Date
ORDER BY Zone, Date;

-- Step 2 – Import your CSV file
SELECT * FROM smartcityenergydb.smartcityenergy;

-- TASK 2 – Top 5 highest energy-consuming consumers by type
SELECT
    MeterID,
    ConsumerType,
    Zone,
    EnergyConsumed_kWh,
    TariffRate,
    (EnergyConsumed_kWh * TariffRate) AS Estimated_Cost
FROM (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY ConsumerType
            ORDER BY EnergyConsumed_kWh DESC
        ) AS Ranking
    FROM SmartCityEnergy
) AS RankedConsumers
WHERE Ranking <= 5
ORDER BY ConsumerType, Ranking;

-- TASK 3 – Monthly consumption trends across zones
SELECT
    Zone,
    MONTH(Date) AS Month_Number,
    MONTHNAME(Date) AS Month_Name,
    SUM(EnergyConsumed_kWh) AS Total_Consumption
FROM SmartCityEnergy
GROUP BY Zone, MONTH(Date), MONTHNAME(Date)
ORDER BY MONTH(Date), Zone;

-- Task 4 – Average Cost Per Zone
SELECT
    Zone,
    ROUND(SUM(EnergyConsumed_kWh * TariffRate), 2)
    AS Total_Estimated_Cost,
    ROUND(AVG(EnergyConsumed_kWh * TariffRate), 2)
    AS Average_Cost
FROM SmartCityEnergy
GROUP BY Zone
ORDER BY Total_Estimated_Cost DESC;

-- TASK 5 – Identify Meters with Highest Faults or Outages
-- Objective: Find faulty meters and identify meters with the longest power outages.
SELECT
    MeterID,
    Zone,
    ConsumerType,
    MeterStatus,
    OutageMinutes
FROM SmartCityEnergy
WHERE MeterStatus = 'Faulty'
   OR OutageMinutes > 0
ORDER BY OutageMinutes DESC
LIMIT 20;

-- TASK 6 – Identify Zones with Lowest Energy Efficiency
 -- Objective: Find zones with high electricity consumption and frequent outages.
SELECT
    Zone,
    ROUND(SUM(EnergyConsumed_kWh), 2) AS Total_Consumption,
    SUM(OutageMinutes) AS Total_Outage_Minutes,
    COUNT(*) AS Total_Readings,
    ROUND(AVG(OutageMinutes), 2) AS Average_Outage,
    ROUND(
        SUM(OutageMinutes) / NULLIF(SUM(EnergyConsumed_kWh), 0),
        4
    ) AS Outage_Per_kWh
FROM SmartCityEnergy
GROUP BY Zone
ORDER BY Outage_Per_kWh DESC;

  -- Interpretation:
-- Higher outage per kWh indicates more outage duration relative to consumption.
-- Higher consumption alone does not mean lower efficiency.
-- This is an operational comparison, not a complete engineering efficiency measurement.

-- TASK 7 – Weekday vs Weekend Peak Usage
-- Objective: Compare electricity peak usage on weekdays and weekends.

SELECT
    CASE
        WHEN DAYOFWEEK(Date) IN (1, 7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS Day_Type,
    COUNT(*) AS Total_Readings,
    ROUND(AVG(PeakUsage_kWh), 2)
    AS Average_Peak_Usage,
    ROUND(MAX(PeakUsage_kWh), 2)
    AS Maximum_Peak_Usage,
    ROUND(SUM(EnergyConsumed_kWh), 2)
    AS Total_Energy_Consumption
FROM SmartCityEnergy
GROUP BY Day_Type;


