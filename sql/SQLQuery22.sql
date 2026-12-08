SELECT
    COUNT(*) AS Total_Buildings,

    CAST(
        (
            COUNT(*) * SUM(Campaign_Expenditure * New_TV_Subscribers)
            - SUM(Campaign_Expenditure) * SUM(New_TV_Subscribers)
        ) * 1.0
        /
        NULLIF(
            SQRT(
                (
                    COUNT(*) * SUM(Campaign_Expenditure * Campaign_Expenditure)
                    - POWER(SUM(Campaign_Expenditure), 2)
                ) *
                (
                    COUNT(*) * SUM(New_TV_Subscribers * New_TV_Subscribers)
                    - POWER(SUM(New_TV_Subscribers), 2)
                )
            ),
            0
        )
        AS DECIMAL(10,4)
    ) AS Spending_Acquisition_Correlation

FROM dbo.TelecomCampaignData;