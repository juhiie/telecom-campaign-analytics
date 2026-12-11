SELECT
    COUNT(*) AS Total_Buildings,
    SUM(Campaign_Expenditure) AS Total_Expenditure,
    SUM(New_TV_Subscribers) AS Total_New_Subscribers,
    ROUND(SUM(Campaign_Expenditure) * 1.0 / NULLIF(SUM(New_TV_Subscribers), 0), 2) AS Acquisition_Cost,
    ROUND(SUM(Estimated_Subscribers_Lost_to_Churn) * 100.0 / NULLIF(SUM(Postcampaign_TV_Subscribers_2016), 0), 2) AS Estimated_Churn_Rate
FROM dbo.TelecomCampaignData
WHERE City = 'Toronto'
AND Campaign_Expenditure <= 3500;
