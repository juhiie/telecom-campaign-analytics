SELECT
    Building_ID,
    City,
    New_TV_Subscribers,
    Estimated_Subscribers_Lost_to_Churn,
    Estimated_TV_Subscribers_2018
FROM dbo.TelecomCampaignData
ORDER BY Estimated_Subscribers_Lost_to_Churn DESC;