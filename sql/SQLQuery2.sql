USE TelecomCampaignDB;
GO

SELECT
    [Building_ID],
    COUNT(*) AS RecordCount
FROM dbo.TelecomCampaignData
GROUP BY [Building_ID]
HAVING COUNT(*) > 1;