SELECT COUNT(*) AS Invalid_Churn_Denominator
FROM dbo.TelecomCampaignData
WHERE Postcampaign_TV_Subscribers_2016 <= 0
   OR Postcampaign_TV_Subscribers_2016 IS NULL;
