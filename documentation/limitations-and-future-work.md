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

## Proposed development roadmap

### Phase 2 — Python and financial scenario analysis

- Reuse the existing synthetic dataset without changing Version 1.0.
- Reproduce selected SQL results in Python using pandas and validate the outputs.
- Explore spending, acquisition and estimated churn relationships using descriptive statistics and visualizations.
- Examine whether associations persist after accounting for available building characteristics, while retaining the limitations of the synthetic sample.
- Develop illustrative revenue, contribution margin, break-even and ROI scenarios using explicitly documented assumptions.

An illustrative ROI model may use estimated incremental contribution before campaign cost, subtract campaign expenditure and divide by campaign expenditure. Assumptions about retention duration, revenue attribution and margins must be clearly separated from observed data. Scenario results must not be presented as actual campaign ROI.

### Phase 3 — Relational data expansion and churn modelling

- Design related building, customer, subscription, campaign and service-event tables.
- Create separately labelled synthetic longitudinal records for modelling practice.
- Establish an observation date, prediction horizon and churn definition.
- Compare a simple baseline with logistic regression and tree-based models.
- Use time-aware validation where appropriate; evaluate precision, recall, PR-AUC and calibration rather than accuracy alone.
- Check for data leakage, segment-level performance differences and limitations before interpreting predictions.
- Explore budget allocation scenarios subject to explicit costs and constraints.

Models trained on simulated labels demonstrate workflow and evaluation methods, not real-world predictive effectiveness.

### Phase 4 — AI-assisted analytics

- Develop a read-only analytics assistant that retrieves project documentation and answers business questions using validated SQL and Python calculations.
- Provide source references and distinguish calculated results from interpretation.
- Restrict database permissions, validate generated queries and prevent unauthorized writes.
- Evaluate answers against known SQL results and test ambiguous or unsupported questions.
- Require the assistant to acknowledge missing evidence instead of inventing business explanations.

## Version control and acceptance criteria

Version 1.0 remains the baseline SQL and Power BI case study. Future phases should be developed separately, with clear dataset provenance, documented assumptions, reproducible code and validation results. New synthetic records must not be confused with observed customer data.

Each extension should answer a defined business question, identify required evidence, document its methodology and limitations, and demonstrate reproducible results before publication.

All future phases are proposals, not completed work.
