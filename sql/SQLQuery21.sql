WITH SpendingGroups AS
(
    SELECT
        CASE
            WHEN Campaign_Expenditure <= 3500
                THEN 'Low Spend'
            WHEN Campaign_Expenditure <= 6000
                THEN 'Medium Spend'
            WHEN Campaign_Expenditure <= 9000
                THEN 'High Spend'
            ELSE 'Very High Spend'
        END AS Spending_Level,

        Campaign_Expenditure,
        Suite_Count,
        New_TV_Subscribers,
        Postcampaign_TV_Subscribers_2016,
        Estimated_Subscribers_Lost_to_Churn

    FROM dbo.TelecomCampaignData
)

SELECT
    Spending_Level,
    COUNT(*) AS Total_Buildings,
    SUM(Campaign_Expenditure) AS Total_Campaign_Spend,
    SUM(Suite_Count) AS Total_Suites,
    SUM(New_TV_Subscribers) AS Total_New_Subscribers,

    CAST(
        SUM(New_TV_Subscribers) * 100.0 /
        NULLIF(SUM(Suite_Count), 0)
        AS DECIMAL(10,2)
    ) AS Building_Penetration_Rate,

    CAST(
        SUM(Campaign_Expenditure) * 1.0 /
        NULLIF(SUM(New_TV_Subscribers), 0)
        AS DECIMAL(10,2)
    ) AS Cost_Per_New_Subscriber,

    SUM(Postcampaign_TV_Subscribers_2016) AS Total_2016_Subscribers,
    SUM(Estimated_Subscribers_Lost_to_Churn) AS Estimated_Churn,

    CAST(
        SUM(Estimated_Subscribers_Lost_to_Churn) * 100.0 /
        NULLIF(SUM(Postcampaign_TV_Subscribers_2016), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Rate

FROM SpendingGroups
GROUP BY Spending_Level
ORDER BY
    CASE Spending_Level
        WHEN 'Low Spend' THEN 1
        WHEN 'Medium Spend' THEN 2
        WHEN 'High Spend' THEN 3
        WHEN 'Very High Spend' THEN 4
    END;