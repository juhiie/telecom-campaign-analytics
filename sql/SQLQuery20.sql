SELECT
    Building_ID,
    City,
    Campaign_Expenditure,
    Suite_Count,
    New_TV_Subscribers,

    CAST(
        New_TV_Subscribers * 100.0 /
        NULLIF(Suite_Count, 0)
        AS DECIMAL(10,2)
    ) AS Building_Penetration_Rate,

    CAST(
        Campaign_Expenditure * 1.0 /
        NULLIF(New_TV_Subscribers, 0)
        AS DECIMAL(10,2)
    ) AS Cost_Per_New_Subscriber,

    CAST(
        Estimated_Subscribers_Lost_to_Churn * 100.0 /
        NULLIF(Postcampaign_TV_Subscribers_2016, 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate

FROM dbo.TelecomCampaignData
ORDER BY Campaign_Expenditure DESC;