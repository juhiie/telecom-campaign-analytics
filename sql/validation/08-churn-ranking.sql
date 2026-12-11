SELECT TOP (10) WITH TIES
    Building_ID,
    City,
    Postcampaign_TV_Subscribers_2016,
    Estimated_Subscribers_Lost_to_Churn,
    ROUND(Estimated_Subscribers_Lost_to_Churn * 100.0 / NULLIF(Postcampaign_TV_Subscribers_2016, 0), 2) AS Estimated_Churn_Rate
FROM dbo.TelecomCampaignData
WHERE Postcampaign_TV_Subscribers_2016 > 0
ORDER BY Estimated_Subscribers_Lost_to_Churn * 100.0 / NULLIF(Postcampaign_TV_Subscribers_2016, 0) DESC;
