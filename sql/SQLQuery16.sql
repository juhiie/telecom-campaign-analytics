SELECT
    City,
    SUM(Postcampaign_TV_Subscribers_2016) AS Total_2016_Subscribers,
    SUM(Estimated_Subscribers_Lost_to_Churn) AS Total_Estimated_Churn,
    ROUND(
        SUM(Estimated_Subscribers_Lost_to_Churn) * 100.0 /
        NULLIF(SUM(Postcampaign_TV_Subscribers_2016), 0),
        2
    ) AS Overall_Estimated_Churn_Rate
FROM dbo.TelecomCampaignData
GROUP BY City
ORDER BY Overall_Estimated_Churn_Rate DESC;