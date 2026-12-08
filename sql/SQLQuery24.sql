SELECT
    COUNT(*) AS Total_Buildings,
    SUM(New_TV_Subscribers) AS Total_New_Subscribers
FROM dbo.TelecomCampaignData;