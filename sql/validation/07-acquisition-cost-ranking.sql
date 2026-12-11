SELECT TOP (10) WITH TIES
    Building_ID,
    City,
    Campaign_Expenditure,
    New_TV_Subscribers,
    ROUND(Campaign_Expenditure * 1.0 / NULLIF(New_TV_Subscribers, 0), 2) AS Acquisition_Cost
FROM dbo.TelecomCampaignData
WHERE New_TV_Subscribers > 0
ORDER BY Campaign_Expenditure * 1.0 / NULLIF(New_TV_Subscribers, 0) ASC;
