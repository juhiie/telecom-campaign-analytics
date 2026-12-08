SELECT *
FROM dbo.TelecomCampaignData
WHERE
    Suite_Count < 0
    OR Precampaign_TV_Subscribers < 0
    OR Postcampaign_TV_Subscribers_2016 < 0
    OR Campaign_Lift_Rate < 0
    OR New_TV_Subscribers < 0
    OR Average_Monthly_Revenue_Per_Customer < 0
    OR Campaign_Expenditure < 0
    OR Estimated_Subscribers_Lost_to_Churn < 0
    OR Estimated_TV_Subscribers_2018 < 0;