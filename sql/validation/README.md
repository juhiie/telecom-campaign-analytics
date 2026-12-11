# SQL Validation

Run these read-only queries against TelecomCampaignDB in SQL Server Management Studio.

| File | QA test |
|---|---|
| [01-kpi-validation.sql](01-kpi-validation.sql) | QA-01 |
| [02-data-integrity.sql](02-data-integrity.sql) | QA-02 |
| [03-churn-denominator.sql](03-churn-denominator.sql) | QA-03 |
| [04-filter-validation.sql](04-filter-validation.sql) | QA-05 |
| [05-building-validation.sql](05-building-validation.sql) | QA-08A |
| [06-penetration-ranking.sql](06-penetration-ranking.sql) | QA-08C |
| [07-acquisition-cost-ranking.sql](07-acquisition-cost-ranking.sql) | QA-08D |
| [08-churn-ranking.sql](08-churn-ranking.sql) | QA-08E |

The existing [Query 8](../SQLQuery8.sql) covers subscriber rankings; [Query 22](../SQLQuery22.sql) and [Query 23](../SQLQuery23.sql) calculate correlations.

See the [QA report](../../documentation/quality-assurance.md) for recorded test results. These scripts use synthetic data.
