# Business Analysis and Project Findings

**Central business question:** How effectively did the campaign acquire and retain subscribers, and which areas warrant further investigation before future campaign spending?

This analysis uses 70 synthetic building records. All findings describe the fictional case study, not actual telecom company performance.

## Overall Campaign Performance

| Metric | Result |
|---|---:|
| Buildings | 70 |
| Total suites | 13,082 |
| New subscribers | 813 |
| Campaign expenditure | $403,000 |
| Building penetration | 6.21% |
| Cost per new subscriber | $495.69 |
| Estimated churn rate | 7.03% |

Rates are calculated from totals, not averages of building-level rates.

## City-Level Subscriber Growth Analysis

**Objective:** Compare subscriber growth between Toronto and Etobicoke.

**Findings:**

| Metric | Etobicoke | Toronto |
|---|---:|---:|
| Buildings | 49 | 21 |
| Total suites | 9,343 | 3,739 |
| New subscribers | 534 | 279 |
| Building penetration | 5.72% | 7.46% |

**Key observations:**
- Etobicoke generated more new subscribers overall (534).
- Toronto achieved higher average new subscribers per building (13.29 compared with 10.90).
- Toronto also achieved higher building penetration (7.46% compared with 5.72%).

**Business interpretation:**

Although Etobicoke generated more subscribers in total, Toronto performed better when comparing new subscribers against total suites.

The following sections examine expenditure and estimated churn before identifying investigation priorities.
## Campaign Spending Efficiency by City

**Business question:** Which city acquired new TV subscribers at a lower campaign cost?

**SQL approach:** Total campaign expenditure was divided by total new subscribers for each city.

| City | Campaign Spending | New Subscribers | Cost per Subscriber |
|---|---:|---:|---:|
| Toronto | $105,500 | 279 | $378.14 |
| Etobicoke | $297,500 | 534 | $557.12 |

**Key findings:**
- Toronto had a lower acquisition cost of $378.14 per subscriber.
- Etobicoke generated more subscribers but had a higher acquisition cost of $557.12.
- Toronto's cost per subscriber was approximately 32% lower than Etobicoke's.

**Business recommendation:** Review the campaign activities in Toronto to identify practices that may help improve acquisition efficiency in Etobicoke. Investigate high-cost buildings before allocating additional campaign spending.

## Customer Churn Analysis

**Business question:** Which city had a lower estimated subscriber churn rate?

**SQL approach:** Calculated the overall estimated churn rate by dividing total estimated subscriber losses by total post-campaign 2016 subscribers for each city.

| City | 2016 Subscribers | Estimated Churn | Churn Rate |
|---|---:|---:|---:|
| Etobicoke | 2,809 | 201.97 | 7.19% |
| Toronto | 1,153 | 76.47 | 6.63% |

**Key findings:**
- Etobicoke had a higher estimated churn rate of 7.19%.
- Toronto had a lower estimated churn rate of 6.63%.
- Toronto's churn rate was 0.56 percentage points lower.

**Business recommendation:** Investigate factors contributing to higher estimated churn in Etobicoke and explore whether retention practices in lower-churn buildings can be applied elsewhere.

## Customer Income Segment Analysis

**Business question:** Which customer income segment showed the strongest campaign penetration?

**SQL approach:** Grouped buildings by customer income segment and calculated total new subscribers as a percentage of total suites.

| Income Segment | Buildings | Total Suites | New Subscribers | Penetration |
|---|---:|---:|---:|---:|
| High income | 10 | 1,442 | 124 | 8.60% |
| Low income | 37 | 7,049 | 463 | 6.57% |
| Medium income | 23 | 4,591 | 226 | 4.92% |

**Key findings:**
- High-income buildings had the highest penetration rate at 8.60%.
- Low-income buildings generated the highest number of new subscribers (463).
- Medium-income buildings had the lowest penetration rate at 4.92%.

**Business recommendation:** Investigate what may be driving stronger penetration in high-income buildings and explore ways to improve campaign performance in medium-income buildings.

*Note: This analysis uses a synthetic practice dataset and does not establish that income causes differences in campaign performance.*

## Customer Income Segment: Acquisition and Retention Analysis

**Business question:** Do income segments with stronger campaign penetration also demonstrate better subscriber retention?

| Income Segment | Penetration Rate | Estimated Churn Rate |
|---|---:|---:|
| High income | 8.60% | 5.30% |
| Low income | 6.57% | 7.11% |
| Medium income | 4.92% | 7.55% |

**Key findings:**
- High-income buildings had the highest penetration (8.60%) and lowest estimated churn (5.30%).
- Medium-income buildings had the lowest penetration (4.92%) and highest estimated churn (7.55%).
- Low-income buildings fell between the other two segments on both measures.

**Business recommendation:** Investigate factors that may contribute to lower acquisition and higher estimated churn in medium-income buildings. Explore whether successful campaign and retention approaches in high-income buildings can inform future strategies.

## Competitor Segment: Acquisition and Retention Analysis

**Business question:** How do campaign acquisition and estimated subscriber retention vary across competitor segments?

| Competitor Segment | Buildings | Penetration Rate | Estimated Churn Rate |
|---|---:|---:|---:|
| Competitor B | 33 | 8.85% | 5.55% |
| Competitor A | 21 | 5.81% | 6.94% |
| Competitor C | 16 | 2.33% | 10.02% |

**Key findings:**
- Competitor B had the highest penetration rate (8.85%) and lowest estimated churn (5.55%).
- Competitor C had the lowest penetration rate (2.33%) and highest estimated churn (10.02%).
- Competitor A showed results between the other two segments.

**Business recommendation:** Investigate what may be contributing to weaker acquisition and higher estimated churn in Competitor C buildings. Review campaign and retention approaches in Competitor B buildings for potentially useful practices.

## Campaign Expenditure vs. Subscriber Acquisition and Retention

**Objective:** Examine whether campaign spending is associated with subscriber acquisition and estimated customer churn.

| Spending Level | Buildings | Total Spend | New Subscribers | Penetration Rate | Cost per New Subscriber | Churn Rate |
|---|---:|---:|---:|---:|---:|---:|
| Low Spend | 30 | $92,000 | 450 | 8.78% | $204.44 | 5.91% |
| Medium Spend | 22 | $116,000 | 272 | 6.16% | $426.47 | 6.24% |
| High Spend | 3 | $25,500 | 19 | 4.17% | $1,342.11 | 8.75% |
| Very High Spend | 15 | $169,500 | 72 | 2.34% | $2,354.17 | 10.06% |

**Key Findings:**

- Low-spend buildings achieved the highest subscriber penetration and lowest acquisition cost.
- Very-high-spend buildings had the lowest penetration and highest acquisition cost.
- Estimated churn increased across the spending groups, from 5.91% in low-spend buildings to 10.06% in very-high-spend buildings.

**Business Recommendation:**

Review high-spending campaigns to identify opportunities to improve targeting and acquisition efficiency. Investigate why some lower-spending buildings achieve stronger results and whether their successful practices can be applied elsewhere.

**Limitation:** These results show an association, not causation. Differences in building size, customer characteristics and campaign conditions may influence the results. The high-spend group also contains only three buildings.


## Correlation Analysis

**Business question:** Is campaign expenditure associated with subscriber acquisition and estimated churn at building level?

**SQL approach:** Pearson correlation across all 70 buildings using [Query 22](../sql/SQLQuery22.sql) and [Query 23](../sql/SQLQuery23.sql).

| Relationship | Correlation | Interpretation |
|---|---:|---|
| Expenditure vs new subscribers | -0.4493 | Negative association |
| Expenditure vs estimated churn rate | +0.7663 | Positive association |

Higher spending was associated with fewer new subscribers and higher estimated churn rates in this synthetic dataset. The results are consistent with the spending-tier analysis, where very-high-spend acquisition cost was approximately 11.5 times low-spend acquisition cost.

**Business recommendation:** Investigate campaign conditions, targeting and competitor differences before changing budgets. Correlation alone cannot establish whether spending caused these outcomes.

## Building-Level Performance

**Business question:** Which buildings provide useful acquisition benchmarks or warrant retention investigation?

| Building | Finding |
|---|---|
| BLDG-057 | Highest new subscriber count (53), highest penetration (18.28%) and lowest acquisition cost ($56.60) |
| BLDG-041 | Second-highest new subscriber count (38), second-highest penetration (13.72%) and second-lowest acquisition cost ($65.79) |
| BLDG-065 | Highest estimated churn rate (12.23%) |

**Business interpretation:** BLDG-057 and BLDG-041 are useful examples of acquisition efficiency within the fictional case study. BLDG-065 is a priority for investigating retention risks. These rankings do not establish the underlying reasons for performance differences.

**Business recommendation:** Compare the conditions associated with the two leading acquisition buildings and investigate potential retention issues in BLDG-065. Additional operational and customer-level evidence would be needed to identify transferable practices or actual churn drivers.

## Prioritized Business Recommendations

| Priority | Proposed action | Supporting finding |
|---|---|---|
| High | Review very-high-spend campaigns before allocating additional funds | $2,354.17 acquisition cost and 10.06% estimated churn |
| High | Investigate retention conditions in BLDG-065 | Highest estimated churn rate, 12.23% |
| High | Investigate weaker performance in Competitor C buildings | 2.33% penetration and 10.02% estimated churn |
| Medium | Examine potentially transferable acquisition practices in Toronto and BLDG-057/041 | Lower acquisition costs and stronger penetration |
| Medium | Evaluate campaign performance across income segments and investigate other explanatory factors | High-income segment has 8.60% penetration and 5.30% estimated churn; medium-income segment has 4.92% and 7.55%, respectively |

Priorities are analytical judgments based on observed fictional performance, not validated estimates of financial impact. Income-segment findings are descriptive and do not justify excluding customers or assuming individual behaviour based on income.

## Conclusion

Within this synthetic case study, higher campaign spending did not consistently correspond to better acquisition or retention outcomes. Toronto and selected low-cost buildings demonstrate stronger acquisition efficiency, while very-high-spend buildings and Competitor C warrant further investigation.

The analysis supports prioritizing further investigation rather than making immediate budget reallocations. Actual campaign ROI, profitability and reasons for customer churn remain unanswered because the necessary observed revenue, cost and customer-level evidence is unavailable.

## Supporting Documentation

- [Data preparation and privacy](data_preparation.md)
- [Quality assurance and validation](quality-assurance.md)
- [Power BI technical implementation](../powerbi/README.md)
