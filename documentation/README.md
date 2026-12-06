# Project Documentation

This folder contains the data dictionary, business requirements, analysis methodology, and project findings.
##Project Findings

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

Although Etobicoke generated more subscribers in total, Toronto performed better when comparing new subscribers against available suites.

Further analysis is needed to understand the effect of campaign expenditure and subscriber churn before making budget allocation recommendations.
### Campaign Spending Efficiency by City

# Business Analysis:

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

### Customer Churn Analysis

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

### Customer Income Segment Analysis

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

### Customer Income Segment: Acquisition and Retention Analysis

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

### Competitor Segment: Acquisition and Retention Analysis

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

### Campaign Expenditure vs. Subscriber Acquisition and Retention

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

*Note: Analysis uses a synthetic practice dataset and does not represent actual telecom company performance.*



*Note: Results are based on a fictional synthetic dataset created for portfolio demonstration.*
