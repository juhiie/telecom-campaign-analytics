# Limitations and Future Work

## Scope of Version 1.0

The current project evaluates subscriber acquisition, campaign spending efficiency and estimated retention using SQL Server and Power BI. It contains 70 synthetic building-level records. The results demonstrate analytical methods, not actual telecom company or customer outcomes.

See [business findings](README.md), [data preparation](data_preparation.md) and [quality assurance](quality-assurance.md).

## Analytical limitations

| Limitation | Implication |
|---|---|
| Synthetic data | Findings cannot be generalized to actual customers or markets. |
| Building-level aggregation | Individual customer behaviour and cancellation reasons cannot be identified. |
| Estimated churn | Fractional estimated subscriber losses are not observed cancellation events. |
| Small and uneven sample | Comparisons may be sensitive to individual buildings; the high-spend tier contains only three buildings. |
| Observational comparisons | Spending, competitor and income associations do not establish causation. |
| Limited financial information | Average monthly revenue per customer and campaign expenditure do not establish realized revenue, margins or profitability. |
| Limited historical observations | Reliable time-series forecasting and customer lifetime value estimation are not supported. |
| Static correlation cards | Full-dataset SQL correlations do not recalculate with slicers or source refreshes. |

## Unanswered business questions

| Question | Additional evidence needed | Proposed analytical approach |
|---|---|---|
| Why did customers leave? | Observed cancellation events, reasons, service history, pricing and tenure | Exploratory analysis, cohort comparisons and statistical modelling |
| What was actual campaign ROI? | Attributable incremental revenue, campaign costs, margins and a credible baseline | Incremental contribution analysis and ROI calculation |
| Was the campaign profitable? | Realized revenue, discounts, installation, service and retention costs | Contribution margin and profitability analysis |
| Can customer churn be predicted? | Customer-level longitudinal records and observed churn labels | Classification models with temporal validation and leakage checks |
| How should future campaign budgets be allocated? | Response estimates, incremental costs, budget constraints and evidence of campaign effectiveness | Scenario modelling and constrained optimization |

## Future work

The next step is to explore the unanswered business questions above as additional data becomes available. Any future analysis using simulated data will be clearly labelled and kept separate from the current project.
