-- =====================================================
-- WattWatch: Analyzing Urban Energy Consumption
-- Part 1 - SQL Based Analysis
-- =====================================================
USE smartcity;

-- Q1: Total and average daily energy consumption by zone
SELECT Zone,
       ROUND(SUM(EnergyConsumed_kWh),2) AS Total_kWh,
       ROUND(AVG(EnergyConsumed_kWh),2) AS Avg_Daily_kWh
FROM energy_data
GROUP BY Zone
ORDER BY Total_kWh DESC;

-- Q2a: Energy consumption by consumer type
SELECT ConsumerType,
       ROUND(SUM(EnergyConsumed_kWh),2) AS Total_kWh,
       ROUND(AVG(EnergyConsumed_kWh),2) AS Avg_kWh_per_Reading
FROM energy_data
GROUP BY ConsumerType
ORDER BY Total_kWh DESC;

-- Q2b: Top 5 highest energy-consuming meters (with consumer type)
SELECT MeterID, ConsumerType,
       ROUND(SUM(EnergyConsumed_kWh),2) AS Total_kWh
FROM energy_data
GROUP BY MeterID, ConsumerType
ORDER BY Total_kWh DESC
LIMIT 5;

-- Q3: Monthly consumption trend across zones
SELECT DATE_FORMAT(Date,'%Y-%m') AS Month,
       Zone,
       ROUND(SUM(EnergyConsumed_kWh),2) AS Monthly_kWh
FROM energy_data
GROUP BY DATE_FORMAT(Date,'%Y-%m'), Zone
ORDER BY Month, Zone;

-- Q4: Average cost per zone (EnergyConsumed x TariffRate)
SELECT Zone,
       ROUND(AVG(EnergyConsumed_kWh * TariffRate),2) AS Avg_Cost,
       ROUND(SUM(EnergyConsumed_kWh * TariffRate),2) AS Total_Cost
FROM energy_data
GROUP BY Zone
ORDER BY Avg_Cost DESC;

-- Q5: Meters with highest number of faults / outages
SELECT MeterID, Zone,
       SUM(MeterStatus = 'Faulty') AS Faulty_Count,
       SUM(OutageMinutes > 0)      AS Outage_Events,
       SUM(OutageMinutes)          AS Total_Outage_Min
FROM energy_data
GROUP BY MeterID, Zone
ORDER BY Faulty_Count DESC, Total_Outage_Min DESC
LIMIT 10;

-- Q6: Zones with lowest efficiency (high usage + frequent outages)
SELECT Zone,
       ROUND(SUM(EnergyConsumed_kWh),2) AS Total_kWh,
       SUM(OutageMinutes)               AS Total_Outage_Min,
       SUM(OutageMinutes > 0)           AS Outage_Events,
       ROUND(SUM(OutageMinutes) / SUM(EnergyConsumed_kWh), 4) AS Outage_Min_per_kWh
FROM energy_data
GROUP BY Zone
ORDER BY Total_Outage_Min DESC, Total_kWh DESC;

-- Q7: Peak usage patterns - weekdays vs weekends
SELECT CASE WHEN DAYOFWEEK(Date) IN (1,7) THEN 'Weekend' ELSE 'Weekday' END AS Day_Type,
       COUNT(*)                          AS Readings,
       ROUND(AVG(PeakUsage_kW),2)        AS Avg_Peak_kW,
       ROUND(MAX(PeakUsage_kW),2)        AS Max_Peak_kW,
       ROUND(AVG(EnergyConsumed_kWh),2)  AS Avg_kWh
FROM energy_data
GROUP BY Day_Type;

-- Q7b: Peak usage by day of week
SELECT DAYNAME(Date) AS Day_Name,
       ROUND(AVG(PeakUsage_kW),2)       AS Avg_Peak_kW,
       ROUND(AVG(EnergyConsumed_kWh),2) AS Avg_kWh
FROM energy_data
GROUP BY DAYNAME(Date), DAYOFWEEK(Date)
ORDER BY DAYOFWEEK(Date);
