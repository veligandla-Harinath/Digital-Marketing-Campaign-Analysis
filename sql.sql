CREATE DATABASE marketing;
USE marketing;
select * from marketing_campaign_dataset;

-- Preview the data and check column types
SELECT * FROM marketing_campaign_dataset LIMIT 10;

DESCRIBE marketing_campaign_dataset;

-- Duplicate check
SELECT Campaign_ID, COUNT(*) AS times
FROM marketing_campaign_dataset
GROUP BY Campaign_ID
HAVING COUNT(*) > 1;

-- Missing value check
SELECT SUM(Clicks IS NULL) AS missing_clicks,
       SUM(Impressions IS NULL) AS missing_impressions,
       SUM(ROI IS NULL) AS missing_roi
FROM marketing_campaign_dataset;

-- 1. Total campaigns, clicks and impressions
SELECT COUNT(*) AS campaigns, SUM(Clicks) AS clicks,
       SUM(Impressions) AS impressions
FROM marketing_campaign_dataset ;

-- 2. Average ROI and conversion rate
SELECT AVG(ROI) AS avg_roi, AVG(Conversion_Rate) AS avg_conversion_rate
FROM marketing_campaign_dataset ;

-- 3. Company with the most clicks
SELECT Company, SUM(Clicks) AS clicks
FROM marketing_campaign_dataset
GROUP BY Company
ORDER BY clicks DESC
LIMIT 1;

-- 4. Channel with the highest click-through rate
SELECT Channel_Used,
       SUM(Clicks) * 100.0 / SUM(Impressions) AS ctr
FROM marketing_campaign_dataset
GROUP BY Channel_Used
ORDER BY ctr DESC
LIMIT 1;

-- 5. Clicks and ROI by campaign type
SELECT Campaign_Type, SUM(Clicks) AS clicks, AVG(ROI) AS avg_roi
FROM marketing_campaign_dataset
GROUP BY Campaign_Type
ORDER BY clicks DESC;

-- 6. Campaigns per company
SELECT Company, COUNT(*) AS campaigns
FROM marketing_campaign_dataset
GROUP BY Company
ORDER BY campaigns DESC;

-- 7. Monthly clicks
SELECT MONTH(`Date`) AS month_no, SUM(Clicks) AS clicks
FROM marketing_campaign_dataset
GROUP BY MONTH(`Date`)
ORDER BY month_no;

-- 8. Average duration by campaign type
SELECT Campaign_Type, AVG(Duration) AS avg_days
FROM marketing_campaign_dataset
GROUP BY Campaign_Type
ORDER BY avg_days DESC;

-- 9. Top 10 acquisition costs
SELECT Acquisition_Cost, AVG(ROI) AS avg_roi,
       AVG(Conversion_Rate) AS avg_conversion_rate
FROM marketing_campaign_dataset
GROUP BY Acquisition_Cost
ORDER BY Acquisition_Cost DESC
LIMIT 10;