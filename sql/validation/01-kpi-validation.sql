USE TelecomCampaignDB;

SELECT
    COUNT(DISTINCT Building_ID) AS Total_Buildings,
    SUM(Suite_Count) AS Total_Suites,
    SUM(New_TV_Subscribers) AS Total_New_Subscribers,
    SUM(Campaign_Expenditure) AS Total_Campaign_Expenditure,
    ROUND(SUM(New_TV_Subscribers) * 100.0 / NULLIF(SUM(Suite_Count), 0), 2) AS Building_Penetration_Rate,
    ROUND(SUM(Campaign_Expenditure) * 1.0 / NULLIF(SUM(New_TV_Subscribers), 0), 2) AS Cost_Per_New_Subscriber,
    ROUND(SUM(Estimated_Subscribers_Lost_to_Churn) * 100.0 / NULLIF(SUM(Postcampaign_TV_Subscribers_2016), 0), 2) AS Estimated_Churn_Rate
FROM dbo.TelecomCampaignData;
