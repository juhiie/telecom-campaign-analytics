# Quality Assurance and Testing

## Objective and scope

Validate the accuracy, consistency and usability of the SQL Server and Power BI implementation before portfolio publication. This case study uses 70 fictional building records; it does not represent actual telecom company performance.

Testing combined SQL cross-checks, formula review, manual Power BI interaction tests and business interpretation review. Results below reflect recorded project testing, not an independent audit or exhaustive automated test suite.

## Test summary

| ID | Test | Status |
|---|---|---|
| QA-01 | Overall KPI accuracy | Passed |
| QA-02 | Targeted data integrity | Passed |
| QA-03 | Correlation calculations | Passed |
| QA-04 | City filtering | Passed |
| QA-05 | Combined slicers | Passed |
| QA-06 | Conditional formatting | Passed for tested scenarios |
| QA-07 | Visual interactions | Passed for tested building |
| QA-08 | Building calculations and rankings | Passed |
| QA-09 | Drill-through and return navigation | Passed by manual testing and confirmation |
| QA-10 | Formatting and usability | Reviewed |
| QA-11 | Business findings | Verified against recorded results |
| QA-12 | Publication readiness | Passed for repository checks |
| QA-13 | DAX formula verification | Passed |

## QA-01: Overall KPI reconciliation

SQL aggregates were compared with Power BI values. Rates use ratios of totals rather than averages of building-level rates.

| Metric | SQL expected | Power BI actual |
|---|---:|---:|
| Buildings | 70 | 70 |
| Total suites | 13,082 | 13,082 |
| New subscribers | 813 | 813 |
| Campaign expenditure | $403,000 | $403,000 |
| Building penetration | 6.21% | 6.21% |
| Cost per new subscriber | $495.69 | $495.69 |
| Estimated churn rate | 7.03% | 7.03% |

All seven values matched at displayed precision.

## QA-02: Data integrity

SQL returned 70 rows and 70 distinct building IDs. Counts of duplicate or missing IDs (as measured by row count minus distinct ID count), invalid suite counts, invalid new subscriber counts, zero-acquisition buildings, invalid expenditure and invalid churn values were all zero. A separate test found zero NULL or non-positive post-campaign subscriber denominators.

Earlier preparation checks also confirmed that all 70 estimated 2018 subscriber counts reconciled with post-campaign 2016 subscribers minus estimated churn within 0.01. See [data preparation](data_preparation.md).

These are targeted checks, not proof of every possible data-quality rule (for example, blank IDs were not separately tested).

## QA-03: Correlation validation

Reviewed the Pearson correlation formulas in SQL Queries [22](../sql/SQLQuery22.sql) and [23](../sql/SQLQuery23.sql), including denominator protection and four-decimal output.

| Relationship | SQL | Power BI |
|---|---:|---:|
| Campaign expenditure vs new subscribers | -0.4493 | -0.4493 |
| Campaign expenditure vs estimated building churn rate | +0.7663 | +0.7663 |

Both calculations cover 70 buildings. The churn calculation uses the rate, not the estimated number of subscribers lost. Power BI cards display fixed full-dataset SQL results and are not slicer-responsive. Correlation does not establish causation.

## QA-04 and QA-05: Slicer and filter context

| Scenario | Expected | Actual |
|---|---|---|
| Toronto only | Churn 6.63%; acquisition cost $378.14 | Matched |
| Toronto and Low Spend | Churn 6.02%; acquisition cost $177.60 | Matched |

Independent SQL for Toronto and Low Spend returned 11 buildings, $32,500 expenditure and 183 new subscribers. All four spending and retention charts responded to the combined selection. Overall findings text remained static by design.

## QA-06: Conditional formatting

| Tested scenario | Expected colour | Observed |
|---|---|---|
| Acquisition cost $177.60 | Green | Green |
| Churn 6.02% | Light green | Light green |
| Toronto very-high-spend churn 9.81% | Amber | Amber |
| Overall very-high-spend churn 10.06% | Red | Red |

Thresholds are illustrative project rules, not industry benchmarks. Not every threshold boundary or table formatting rule was independently tested.

## QA-07: Visual interactions

Selecting BLDG-057 in the Building ID slicer filtered the detail table to that building while leaving all four ranking charts unchanged, as intended. Clearing the selection restored the overall view. Scope: manually tested interaction, not every possible filter combination.

## QA-08: Building calculations and ranking

Independent SQL for BLDG-057 matched the recorded Power BI table: Toronto, 290 suites, 53 new subscribers, 18.28% penetration, $56.60 acquisition cost and 7.21% estimated churn.

| Ranking chart | SQL entries | Matching recorded Power BI entries |
|---|---:|---:|
| Highest new subscriber count | 10 | 10 |
| Highest penetration rate | 10 | 10 |
| Lowest acquisition cost | 11 | 11 |
| Highest estimated churn rate | 10 | 10 |

All 41 ranking entries matched the previously recorded chart results at displayed precision. The lowest-cost chart contains 11 buildings because BLDG-010 and BLDG-031 tie at the tenth position ($145.83 each). SQL validation used unrounded ratios for sorting and TOP WITH TIES for ratio rankings. Equal displayed values do not necessarily imply equal unrounded values.

BLDG-057 led acquisition (53 new subscribers, 18.28% penetration, $56.60 acquisition cost). BLDG-065 had the highest estimated churn rate (12.23%).

## QA-09: Drill-through

Manual testing confirmed navigation from building-level charts to the hidden Building Details page using Building_ID filter context. BLDG-057 displayed its individual KPIs and profile. BLDG-065 was tested as a high-churn example. Return navigation via the Back button was previously tested and confirmed. Profile fields were not independently reconciled against SQL in this test.

## QA-10: Formatting and usability

Reviewed the four visible report pages for consistent headers, KPI formatting, chart labels, navigation and readable presentation. The hidden detail page was functionally tested. Some ranking charts require scrolling; optional cosmetic changes were deferred. No formal accessibility audit was performed.

## QA-11: Business findings

The recorded executive findings were reconciled with SQL analysis and ranking results:

- Toronto penetration was 7.46% versus Etobicoke's 5.72%; acquisition cost was approximately 32% lower ($378.14 versus $557.12).
- Very-high-spend acquisition cost was approximately 11.5 times low-spend cost ($2,354.17 versus $204.44).
- Estimated churn rose across spending groups from 5.91% to 10.06%.
- Competitor C had the lowest penetration (2.33%) and highest estimated churn (10.02%) among competitor segments.
- High-income buildings had the highest penetration (8.60%) and lowest estimated churn (5.30%) among income segments.
- BLDG-057 led acquisition and BLDG-065 led estimated churn.

Recommendations are investigation priorities, not proven financial benefits. Actual profitability, ROI and churn drivers cannot be established from this dataset. The high-spend group contains only three buildings. This review relied on recorded executive findings rather than a fresh inspection of the final summary page. See [business findings](README.md).

## QA-12: Publication readiness

The report author confirmed local report saving, clearing active selections, setting Executive Summary as the opening page and saving validation SQL queries. The PBIX, five dashboard screenshots, [validation SQL scripts](../sql/validation/) and DAX evidence are present in the repository. The main README is published. Final repository review confirmed the expected files and relative documentation link targets are present. The author reviewed the rendered main README. The uploaded PBIX was not independently opened or refreshed.

## QA-13: DAX formula verification

The Power BI Data pane and DAX Query View confirmed seven explicit measures and two calculated columns. Copied query results matched all nine definitions in the [DAX library](../dax/), ignoring whitespace and the optional positive sign on the churn correlation.

**Model inventory**

![DAX inventory](validation-evidence/01-dax-inventory.png)

**Measure verification**

![Measure validation](validation-evidence/02-measure-validation.png)

**Calculated column verification**

![Calculated column validation](validation-evidence/03-calculated-column-validation.png)

The calculated column screenshot truncates the expressions; complete copied results were compared separately. This verifies the reported local model formulas, not an independent execution of the uploaded PBIX.

## Acceptance status

Analytical and functional validation is complete within the tested scope. Version 1.0 portfolio publication is complete within the reviewed scope. No claim is made of exhaustive testing, independent user acceptance testing, production deployment or validation against real customer outcomes.
