WITH BuildingChurn AS
(
    SELECT
        Campaign_Expenditure,
        Estimated_Subscribers_Lost_to_Churn * 100.0 /
        NULLIF(Postcampaign_TV_Subscribers_2016, 0) AS Churn_Rate
    FROM dbo.TelecomCampaignData
)
SELECT
    COUNT(*) AS Total_Buildings,

    CAST(
        (
            COUNT(*) * SUM(Campaign_Expenditure * Churn_Rate)
            - SUM(Campaign_Expenditure) * SUM(Churn_Rate)
        ) * 1.0
        /
        NULLIF(
            SQRT(
                (
                    COUNT(*) * SUM(Campaign_Expenditure * Campaign_Expenditure)
                    - POWER(SUM(Campaign_Expenditure), 2)
                ) *
                (
                    COUNT(*) * SUM(Churn_Rate * Churn_Rate)
                    - POWER(SUM(Churn_Rate), 2)
                )
            ),
            0
        )
        AS DECIMAL(10,4)
    ) AS Spending_Churn_Correlation

FROM BuildingChurn;