SELECT
    Building_ID,
    Precampaign_TV_Subscribers,
    Postcampaign_TV_Subscribers_2016,
    New_TV_Subscribers,
    Postcampaign_TV_Subscribers_2016
        - Precampaign_TV_Subscribers AS Subscriber_Change,
    (Postcampaign_TV_Subscribers_2016
        - Precampaign_TV_Subscribers)
        - New_TV_Subscribers AS Difference
FROM dbo.TelecomCampaignData;