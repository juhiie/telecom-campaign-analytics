SELECT
    Building_ID,
    Postcampaign_TV_Subscribers_2016,
    Estimated_Subscribers_Lost_to_Churn,
    Estimated_TV_Subscribers_2018,
    Postcampaign_TV_Subscribers_2016
        - Estimated_Subscribers_Lost_to_Churn AS Calculated_2018_Subscribers
FROM dbo.TelecomCampaignData
WHERE ABS(
    Estimated_TV_Subscribers_2018 -
    (Postcampaign_TV_Subscribers_2016
        - Estimated_Subscribers_Lost_to_Churn)
) > 0.01;