# Telecom Campaign Performance & Customer Churn Analytics

An end-to-end business intelligence case study using SQL Server and Power BI to evaluate subscriber acquisition, campaign spending efficiency and estimated customer retention across 70 synthetic building records in Toronto and Etobicoke.

## Business question

How effectively did the campaign acquire and retain subscribers, and which areas warrant further investigation before future campaign spending?

## Project Workflow

```mermaid
flowchart TD
    A[Business Requirements and Questions] --> B[Data Preparation and Privacy]
    B --> C[SQL Server Setup and Data Import]
    C --> D[Data Quality Assessment]
    D --> E[SQL Business Analysis]
    E --> F[Power BI Development and DAX]
    F --> G[Business Findings and Recommendations]
    G --> H[Quality Assurance and Validation]
    H --> I[Documentation and Publication]
```

## Executive summary

| Metric | Result |
|---|---:|
| Buildings | 70 |
| Total suites | 13,082 |
| New subscribers | 813 |
| Campaign expenditure | $403,000 |
| Building penetration | 6.21% |
| Cost per new subscriber | $495.69 |
| Estimated churn rate | 7.03% |

![Executive summary](powerbi/01-executive-summary.png)

## Key findings

- Toronto achieved higher penetration (7.46% vs. 5.72%) and approximately 32% lower acquisition cost than Etobicoke.
- Very-high-spend buildings had an acquisition cost of $2,354.17, approximately 11.5 times that of low-spend buildings.
- Estimated churn increased across spending tiers from 5.91% to 10.06%.
- Competitor C had the lowest penetration (2.33%) and highest estimated churn (10.02%) among competitor segments.
- High-income buildings had the highest penetration (8.60%) and lowest estimated churn (5.30%) among income segments.
- BLDG-057 led acquisition, while BLDG-065 had the highest estimated churn (12.23%).

**Recommendations:** Investigate very-high-spend campaigns, Competitor C buildings and BLDG-065 before allocating additional funds. Examine potentially transferable acquisition practices in Toronto and leading buildings.

[Detailed business analysis and recommendations](documentation/README.md)

## Power BI report

[Download the PBIX report](powerbi/TelecomCampaignAnalysis.pbix) · [Technical implementation](powerbi/README.md)

### Campaign Performance & Acquisition

Compares city, competitor and income segments and examines associations between expenditure, acquisition and estimated churn.

![Campaign performance](powerbi/02-campaign-performance.png)

### Campaign Spending & Retention

Interactive city and spending-tier filters, acquisition cost and estimated churn comparisons, and conditional formatting.

![Spending and retention](powerbi/03-spending-retention.png)

### Building-Level Performance

Building rankings and a detailed table with a Building ID slicer.

![Building performance](powerbi/04-building-performance.png)

### Building Details

Hidden drill-through page showing individual building KPIs and profile information.

![Building details](powerbi/05-building-details.png)

## Technical implementation

**Tools:** Excel, SQL Server Express, SQL Server Management Studio, SQL, Power BI Desktop and DAX.

The dataset was prepared and imported into SQL Server, analysed using SQL, and imported into a single-table Power BI model. The report uses seven explicit DAX measures, two calculated columns, slicers, visual interactions and drill-through navigation.

| Resource | Contents |
|---|---|
| [Dataset](data/) | Synthetic building-level workbook |
| [Data preparation](documentation/data_preparation.md) | Data preparation and privacy |
| [SQL analysis](sql/) | 24 analysis and exploration queries |
| [SQL validation](sql/validation/) | Eight additional QA queries |
| [DAX formulas](dax/) | Seven measures and two calculated columns |
| [Power BI documentation](powerbi/README.md) | Model, visuals and report functionality |
| [Quality assurance](documentation/quality-assurance.md) | Test results and DAX validation screenshots |
| [Limitations](documentation/limitations-and-future-work.md) | Unanswered business questions and data requirements |

## Validation

SQL and Power BI matched on seven overall KPIs and 41 building ranking entries. Selected filter combinations, conditional formatting and drill-through navigation were tested manually. All nine DAX definitions were verified against local Power BI query results.

## Limitations

This project uses fictional data for educational and portfolio purposes, not actual company or customer records. Churn is estimated, and correlations do not establish causation. Actual ROI, profitability and churn drivers require additional evidence. The high-spend group contains only three buildings.

## Opening the report

Open the PBIX file in Power BI Desktop to explore the imported data snapshot. Refreshing the source requires a compatible SQL Server database and updated connection settings.
