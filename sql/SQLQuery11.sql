SELECT
    Building_ID,
    City,
    Campaign_Expenditure,
    New_TV_Subscribers,
    ROUND(
        Campaign_Expenditure * 1.0 /
        NULLIF(New_TV_Subscribers, 0),
        2
    ) AS Cost_Per_New_Subscriber
FROM dbo.TelecomCampaignData
ORDER BY Cost_Per_New_Subscriber ASC;