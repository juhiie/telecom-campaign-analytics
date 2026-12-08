SELECT
    Building_ID,
    Suite_Count,
    New_TV_Subscribers,
    Campaign_Lift_Rate,
    CAST(
        (New_TV_Subscribers * 100.0) / NULLIF(Suite_Count, 0)
        AS DECIMAL(10,2)
    ) AS Calculated_Lift_Percentage
FROM dbo.TelecomCampaignData;