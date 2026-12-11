# DAX Formula Library

This folder makes the recorded Power BI formulas available for review without opening the PBIX report.

- [Measures](measures.dax): seven recorded explicit measures.
- [Calculated columns](calculated_columns.dax): two spending classification and sorting columns.

| Formula | Business purpose |
|---|---|
| Building Penetration Rate | New subscribers divided by total suites |
| Cost per New Subscriber | Campaign expenditure divided by new subscribers |
| Churn Rate | Estimated subscriber losses divided by post-campaign subscribers |
| Building Penetration by City | Same penetration calculation in city filter context |
| Building Penetration by Competitor | Same penetration calculation in competitor filter context |
| Spend vs Subscriber Correlation | Fixed SQL-calculated Pearson correlation (-0.4493) |
| Spend vs Churn Correlation | Fixed SQL-calculated Pearson correlation (+0.7663) |
| Spending_Level | Classify building expenditure into four tiers |
| Spending_Level_Sort | Preserve the business order of those tiers |

The city and competitor penetration measures repeat the core ratio; a single reusable measure would also work under the corresponding visual filter context. The fixed correlations are not dynamic DAX correlation calculations.

The files are collections of individual definitions for review, not standalone executable DAX queries. Create each definition separately in Power BI Desktop. Format rate measures as percentages and acquisition cost as currency. Sort Spending_Level by Spending_Level_Sort.

All seven explicit measures and both calculated columns were verified against copied DAX Query View results from the local Power BI model. The names and formulas match this library. Implicit visual aggregations are not listed as explicit measures. See [validation screenshots and results](../documentation/quality-assurance.md#qa-13-dax-formula-verification). The uploaded PBIX was not independently executed.

See [validation results](../documentation/quality-assurance.md) for SQL reconciliation. All data is synthetic.
