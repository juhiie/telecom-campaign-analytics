SELECT
    COUNT(*) AS TotalRows,

    SUM(CASE WHEN Building_ID IS NULL THEN 1 ELSE 0 END) AS Missing_Building_ID,
    SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS Missing_City,
    SUM(CASE WHEN Suite_Count IS NULL THEN 1 ELSE 0 END) AS Missing_Suite_Count,
    SUM(CASE WHEN Precampaign_TV_Subscribers IS NULL THEN 1 ELSE 0 END) AS Missing_PreCampaign,
    SUM(CASE WHEN Postcampaign_TV_Subscribers_2016 IS NULL THEN 1 ELSE 0 END) AS Missing_PostCampaign,
    SUM(CASE WHEN Campaign_Lift_Rate IS NULL THEN 1 ELSE 0 END) AS Missing_Campaign_Lift,
    SUM(CASE WHEN New_TV_Subscribers IS NULL THEN 1 ELSE 0 END) AS Missing_New_Subscribers,
    SUM(CASE WHEN Average_Monthly_Revenue_Per_Customer IS NULL THEN 1 ELSE 0 END) AS Missing_Revenue,
    SUM(CASE WHEN Customer_Income_Segment IS NULL THEN 1 ELSE 0 END) AS Missing_Income_Segment,
    SUM(CASE WHEN Competitor_Segment IS NULL THEN 1 ELSE 0 END) AS Missing_Competitor_Segment,
    SUM(CASE WHEN Demographic_Segment IS NULL THEN 1 ELSE 0 END) AS Missing_Demographic_Segment,
    SUM(CASE WHEN Campaign_Expenditure IS NULL THEN 1 ELSE 0 END) AS Missing_Campaign_Expenditure,
    SUM(CASE WHEN Estimated_Subscribers_Lost_to_Churn IS NULL THEN 1 ELSE 0 END) AS Missing_Churn,
    SUM(CASE WHEN Estimated_TV_Subscribers_2018 IS NULL THEN 1 ELSE 0 END) AS Missing_2018_Subscribers

FROM dbo.TelecomCampaignData;