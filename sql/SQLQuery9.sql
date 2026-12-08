SELECT
    City,
    COUNT(*) AS Number_of_Buildings,
    SUM(Suite_Count) AS Total_Suites,
    SUM(New_TV_Subscribers) AS Total_New_Subscribers,
    AVG(New_TV_Subscribers * 1.0) AS Average_New_Subscribers
FROM dbo.TelecomCampaignData
GROUP BY City
ORDER BY Total_New_Subscribers DESC;