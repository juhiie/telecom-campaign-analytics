SELECT
    Building_ID,
    City,
    Suite_Count,
    New_TV_Subscribers,
    ROUND(New_TV_Subscribers * 100.0 / NULLIF(Suite_Count, 0), 2) AS Penetration_Rate,
    ROUND(Campaign_Expenditure * 1.0 / NULLIF(New_TV_Subscribers, 0), 2) AS Acquisition_Cost,
    ROUND(Estimated_Subscribers_Lost_to_Churn * 100.0 / NULLIF(Postcampaign_TV_Subscribers_2016, 0), 2) AS Estimated_Churn_Rate
FROM dbo.TelecomCampaignData
WHERE Building_ID = 'BLDG-057';
