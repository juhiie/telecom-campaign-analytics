SELECT
    City,
    SUM(Campaign_Expenditure) AS Total_Campaign_Spending,
    SUM(New_TV_Subscribers) AS Total_New_Subscribers,
    ROUND(
        SUM(Campaign_Expenditure) * 1.0 /
        NULLIF(SUM(New_TV_Subscribers), 0),
        2
    ) AS Cost_Per_New_Subscriber
FROM dbo.TelecomCampaignData
GROUP BY City
ORDER BY Cost_Per_New_Subscriber ASC;