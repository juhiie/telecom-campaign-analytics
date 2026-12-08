SELECT
    Competitor_Segment,
    COUNT(*) AS Number_of_Buildings,
    SUM(Suite_Count) AS Total_Suites,
    SUM(New_TV_Subscribers) AS Total_New_Subscribers,
    ROUND(
        SUM(New_TV_Subscribers) * 100.0 /
        NULLIF(SUM(Suite_Count), 0),
        2
    ) AS Building_Penetration_Rate,
    SUM(Postcampaign_TV_Subscribers_2016) AS Total_2016_Subscribers,
    SUM(Estimated_Subscribers_Lost_to_Churn) AS Total_Estimated_Churn,
    ROUND(
        SUM(Estimated_Subscribers_Lost_to_Churn) * 100.0 /
        NULLIF(SUM(Postcampaign_TV_Subscribers_2016), 0),
        2
    ) AS Estimated_Churn_Rate
FROM dbo.TelecomCampaignData
GROUP BY Competitor_Segment
ORDER BY Building_Penetration_Rate DESC;