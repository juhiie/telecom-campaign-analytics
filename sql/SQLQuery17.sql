SELECT
    Customer_Income_Segment,
    COUNT(*) AS Number_of_Buildings,
    SUM(Suite_Count) AS Total_Suites,
    SUM(New_TV_Subscribers) AS Total_New_Subscribers,
    ROUND(
        SUM(New_TV_Subscribers) * 100.0 /
        NULLIF(SUM(Suite_Count), 0),
        2
    ) AS Building_Penetration_Percentage
FROM dbo.TelecomCampaignData
GROUP BY Customer_Income_Segment
ORDER BY Building_Penetration_Percentage DESC;