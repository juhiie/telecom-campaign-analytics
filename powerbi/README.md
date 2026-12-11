# Power BI Report — Telecom Campaign Performance & Customer Churn Analytics

## Purpose

An interactive business intelligence report evaluating subscriber acquisition, campaign spending efficiency and estimated retention across 70 synthetic building records. All results are fictional portfolio examples, not actual telecom company performance.

## Data connection and model

- Source: SQL Server Express, database TelecomCampaignDB, table dbo.TelecomCampaignData.
- Development server: localhost\\SQLEXPRESS.
- Connection mode: Import.
- Grain: one record per building.
- Model: a single building-level analytical table, rather than a multi-table star schema.
- SQL Server and SSMS were used for data preparation, exploration and independent validation.

Import mode provides an interactive report using an imported snapshot. Refreshing on another computer requires a compatible SQL Server database and updated connection settings. See [data preparation](../documentation/data_preparation.md).

## Core DAX measures

Measures calculate ratios of totals in the current filter context, rather than averaging individual building rates. DIVIDE protects against zero denominators.

```dax
Building Penetration Rate =
DIVIDE(
    SUM('TelecomCampaignData'[New_TV_Subscribers]),
    SUM('TelecomCampaignData'[Suite_Count])
)

Cost per New Subscriber =
DIVIDE(
    SUM('TelecomCampaignData'[Campaign_Expenditure]),
    SUM('TelecomCampaignData'[New_TV_Subscribers])
)

Churn Rate =
DIVIDE(
    SUM('TelecomCampaignData'[Estimated_Subscribers_Lost_to_Churn]),
    SUM('TelecomCampaignData'[Postcampaign_TV_Subscribers_2016])
)
```

Penetration and churn are formatted as percentages; acquisition cost is formatted as currency. Penetration measures used for city and competitor visuals apply the same ratio. Building penetration is distinct from the imported Campaign_Lift_Rate, which uses post-campaign subscribers as its denominator.

Two fixed measures display full-dataset Pearson correlations calculated in SQL:

```dax
Spend vs Subscriber Correlation = -0.4493
Spend vs Churn Correlation = 0.7663
```

These values do not recalculate under slicers or after source data changes. The report identifies them as full-dataset SQL results. The churn correlation uses building-level estimated churn rates, not counts of lost subscribers.

## Calculated columns and category ordering

Campaign spending is grouped into four illustrative tiers.

```dax
Spending_Level =
SWITCH(
    TRUE(),
    TelecomCampaignData[Campaign_Expenditure] <= 3500, "Low Spend",
    TelecomCampaignData[Campaign_Expenditure] <= 6000, "Medium Spend",
    TelecomCampaignData[Campaign_Expenditure] <= 9000, "High Spend",
    "Very High Spend"
)

Spending_Level_Sort =
SWITCH(
    TRUE(),
    TelecomCampaignData[Campaign_Expenditure] <= 3500, 1,
    TelecomCampaignData[Campaign_Expenditure] <= 6000, 2,
    TelecomCampaignData[Campaign_Expenditure] <= 9000, 3,
    4
)
```

Spending_Level is sorted by Spending_Level_Sort to preserve the business order from low to very high. Both columns reference expenditure directly, avoiding circular dependencies. These categories are project-defined, not industry standards.

## Report pages

| Page | Purpose | Main visuals and functionality |
|---|---|---|
| Executive Summary | Communicate overall results and priorities | Six KPI cards, findings, recommendations and limitations |
| Campaign Performance & Acquisition | Compare acquisition and retention patterns | Four KPI cards, eight column charts across city, competitor and income segments, two scatter plots with trendlines and two correlation cards |
| Campaign Spending & Retention | Compare spending efficiency and estimated churn | Four charts, City and Spending_Level button slicers, conditional colours and overall findings |
| Building-Level Performance | Identify strongest acquisition and highest-churn buildings | Four horizontal ranking charts, detailed table and single-select Building_ID slicer |
| Building Details (hidden) | Inspect an individual building | Six performance cards, four profile cards, drill-through and Back navigation |

### Executive Summary

Full-dataset KPI values: 813 new subscribers, $403,000 expenditure, 6.21% penetration, $495.69 acquisition cost, 7.03% estimated churn and 70 buildings. This is the intended opening page.

### Campaign Performance & Acquisition

Column charts compare new subscriber counts, penetration and estimated churn across relevant city, competitor and income segments. Scatter plots examine campaign expenditure against new subscribers and building-level estimated churn rate. Trendlines and SQL correlation cards describe associations, not causal effects.

### Campaign Spending & Retention

City and spending-tier slicers filter all four charts together. The overall findings text is static and describes the full dataset.

Conditional formatting rules used for the spending charts:

| Acquisition cost | Colour |
|---|---|
| Below $300 | Green |
| $300 to below $500 | Light green |
| $500 to below $1,500 | Orange |
| $1,500 or above | Red |

| Estimated churn rate | Colour |
|---|---|
| Below 6% | Green |
| 6% to below 8% | Light green |
| 8% to below 10% | Orange |
| 10% or above | Red |

Percentage measures are stored as decimal ratios, so churn formatting uses numeric thresholds 0.06, 0.08 and 0.10. These thresholds are illustrative, not validated operational benchmarks.

### Building-Level Performance

Visual-level Top N filters rank buildings by new subscribers, penetration, lowest acquisition cost and highest estimated churn. The lowest-cost chart includes 11 buildings because two buildings tie at the tenth position. The chart title identifies this behaviour.

The table includes building ID, city, spending level, suite count, new subscribers, penetration, acquisition cost and estimated churn. Data bars highlight acquisition counts and conditional colours highlight cost and churn.

Edit interactions was used to configure the Building_ID slicer to filter the table only, leaving the four ranking charts unchanged.

### Building Details

Building_ID is the drill-through field. Keep all filters is enabled and cross-report drill-through is disabled. The hidden page is reached from building-level visuals and includes an automatically generated Back button.

Performance cards display building ID, suites, new subscribers, penetration, acquisition cost and estimated churn. Profile cards show city, spending tier, income segment and competitor segment. Text profile fields use First aggregation in the single-building context.

## Design and usability

The visible pages use consistent dark-blue (#17365D) headers, white header text, white visual backgrounds and coordinated blue chart colours. Executive findings consolidate business interpretation rather than repeating it on every page. Some ranking visuals require scrolling. No formal accessibility audit was performed.

## Validation

SQL and Power BI results were reconciled for overall KPIs, selected filter combinations, correlations and building rankings. Manual tests covered slicer interactions, conditional formatting and drill-through navigation.

See the [quality assurance report](../documentation/quality-assurance.md) for expected and actual results, test coverage and limitations.

## Skills demonstrated

- Connecting to SQL Server and importing analytical data.
- Creating DAX measures and calculated columns.
- Applying filter context and ratio-based aggregation.
- Configuring sorting, slicers, visual interactions and Top N filters.
- Implementing conditional formatting and drill-through.
- Designing executive and operational report pages.
- Validating report calculations against SQL.

These activities support practical Power BI learning; they do not imply certification or production deployment.

## Limitations and publication status

The report uses synthetic building-level data and estimated churn. It cannot establish actual churn drivers, realized ROI or profitability. Correlation cards and narrative findings are static. The technical documentation reflects the recorded development and testing process, not a fresh inspection of the final PBIX model.

The final PBIX and dashboard screenshots are pending repository upload. Once available, open the PBIX in Power BI Desktop to explore the imported snapshot; source refresh requires the appropriate database connection.
