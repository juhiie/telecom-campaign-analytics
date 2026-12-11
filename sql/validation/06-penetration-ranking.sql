SELECT TOP (10) WITH TIES
    Building_ID,
    City,
    Suite_Count,
    New_TV_Subscribers,
    ROUND(New_TV_Subscribers * 100.0 / NULLIF(Suite_Count, 0), 2) AS Building_Penetration_Rate
FROM dbo.TelecomCampaignData
ORDER BY New_TV_Subscribers * 100.0 / NULLIF(Suite_Count, 0) DESC;
