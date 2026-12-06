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

##Business Analysis:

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

*Note: This analysis uses a synthetic practice dataset and does not represent actual Bell Canada campaign performance.*

*Note: Results are based on a fictional synthetic dataset created for portfolio demonstration.*
