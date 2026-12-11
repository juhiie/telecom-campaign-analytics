SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Building_ID) AS Unique_Buildings,
    COUNT(*) - COUNT(DISTINCT Building_ID) AS Duplicate_Or_Missing_IDs,
    SUM(CASE WHEN Suite_Count IS NULL OR Suite_Count <= 0 THEN 1 ELSE 0 END) AS Invalid_Suite_Count,
    SUM(CASE WHEN New_TV_Subscribers IS NULL OR New_TV_Subscribers < 0 THEN 1 ELSE 0 END) AS Invalid_New_Subscribers,
    SUM(CASE WHEN New_TV_Subscribers = 0 THEN 1 ELSE 0 END) AS Zero_Acquisition_Buildings,
    SUM(CASE WHEN Campaign_Expenditure IS NULL OR Campaign_Expenditure < 0 THEN 1 ELSE 0 END) AS Invalid_Expenditure,
    SUM(CASE WHEN Estimated_Subscribers_Lost_to_Churn IS NULL OR Postcampaign_TV_Subscribers_2016 IS NULL OR Estimated_Subscribers_Lost_to_Churn < 0 OR Estimated_Subscribers_Lost_to_Churn > Postcampaign_TV_Subscribers_2016 THEN 1 ELSE 0 END) AS Invalid_Churn
FROM dbo.TelecomCampaignData;
