SELECT
    Building_ID,
    New_TV_Subscribers,
    Postcampaign_TV_Subscribers_2016,
    Campaign_Lift_Rate,

    CAST(
        New_TV_Subscribers * 1.0 /
        NULLIF(Postcampaign_TV_Subscribers_2016, 0)
        AS DECIMAL(10,4)
    ) AS Calculated_Stored_Rate,

    CAST(
        New_TV_Subscribers * 100.0 /
        NULLIF(Suite_Count, 0)
        AS DECIMAL(10,2)
    ) AS Building_Penetration_Percentage

FROM dbo.TelecomCampaignData;