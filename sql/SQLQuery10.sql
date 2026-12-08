SELECT
    City,
    SUM(Suite_Count) AS Total_Suites,
    SUM(New_TV_Subscribers) AS Total_New_Subscribers,
    ROUND(
        SUM(New_TV_Subscribers) * 100.0 /
        SUM(Suite_Count), 2
    ) AS Building_Penetration_Percentage
FROM dbo.TelecomCampaignData
GROUP BY City;