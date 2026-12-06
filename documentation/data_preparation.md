# Data Preparation and Synthetic Dataset Creation

## 1. Background

The original project was based on a telecom campaign analysis dataset containing building-level subscriber information, campaign performance metrics, customer revenue indicators, and demographic segments.

To make the project suitable for public portfolio use, the original dataset was not published.

## 2. Data Privacy and Synthetic Data Generation

A synthetic dataset was created to preserve the analytical structure and business context of the original data without exposing confidential company or customer information.

The synthetic dataset uses fictional records and values. It is not a copy of the original company's customer or business records.

## 3. Data Preparation

The preparation process included:

- Reviewing the original dataset's column structure and business context.
- Identifying relevant analytical fields and metrics.
- Creating fictional building-level records and campaign measurements.
- Maintaining appropriate data types for numerical, categorical, and financial fields.
- Preparing the dataset in CSV format for SQL Server and Power BI analysis.

### Subscriber Churn Validation

**Validation performed:** Checked whether estimated 2018 TV subscribers matched the 2016 post-campaign subscriber count minus estimated subscribers lost to churn.

**Formula:**

`Estimated 2018 Subscribers = Post-campaign 2016 Subscribers - Estimated Subscribers Lost to Churn`

**Result:** All 70 building records passed this validation. No discrepancies greater than 0.01 were found.

**Conclusion:** The subscriber figures are internally consistent and suitable for the next stage of churn analysis.
## 4. Intended Analysis

The prepared dataset will support analysis of:

- Pre- and post-campaign subscriber changes.
- Campaign lift and acquisition performance.
- Revenue and campaign expenditure.
- Estimated subscriber churn.
- Performance across customer income, competitor, and demographic segments.
- 
##4.1 Campaign Rate Validation

Validated the stored `Campaign_Lift_Rate` against a recalculated rate across all 70 building records.

- The stored rate is consistent with `New_TV_Subscribers / Postcampaign_TV_Subscribers_2016`, subject to minor rounding differences.
- Building penetration was independently calculated as `New_TV_Subscribers / Suite_Count * 100`.
- These metrics use different denominators and are therefore treated separately in subsequent analysis.

**Data quality note:** The original campaign lift label may imply building penetration, but the imported rate represents the share of post-campaign subscribers who are new subscribers. Both measures will be retained with clear definitions for analysis.

## 5. Privacy Statement

All records in the published dataset are synthetic. No confidential source records or personally identifiable customer information are included.

The project demonstrates a portfolio workflow using a privacy-conscious, synthetic dataset.
