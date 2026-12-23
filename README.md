# lending-club-credit-risk-analysis
LendingClub Credit Risk Analysis using Python, SQL Server (Docker), and Power BI. Analyzes default risk and net return across credit grades, loan terms, DTI, income, and 2012-2013 cohort.
# LendingClub Credit Risk Analysis

**Business question:** Which borrower and loan characteristics are associated with the highest default rates, and does the interest rate charged actually compensate for the risk?

**Tools:** Python (pandas) · SQL Server 2022 (Docker) · Power BI

## Dashboard

| Page 1: Portfolio overview | Page 2: Cohort 2012-2013 |
|---|---|
| ![Page 1](dashboard/page1_overview.png) | ![Page 2](dashboard/page2_cohort.png) |

## Data

- - **Source:** LendingClub accepted loans 2007-2018 Q4 ([Kaggle – wordsforthewise/lending-club]https://www.kaggle.com/datasets/wordsforthewise/lending-club?resource=download)).
- **Scope:** only loans with an outcome (`Fully Paid` or `Charged Off`): **1,345,310 loans**, about **$19.4B** funded, average interest rate **13.24%**, overall default rate **19.96%**.
- Loans still `Current` or `Late` are excluded, because their outcome is unknown.

## Method

1. **Python** (`python/clean_data.py`): read the 1.6 GB file in chunks, keep 16 relevant columns, keep finished loans only, create `is_default`, `term_months`, `issue_date`.
2. **SQL Server** (`sql/`): load into table `loans`, then create the view `loans_clean` (see `00_create_view_loans_clean.sql`).
3. **Data quality handling**

   | Issue | Rows | Treatment |
   |---|---|---|
   | `dti` missing | 374 | NULL, excluded from DTI analysis |
   | `dti` outside 0-100 (values -1 and 999) | 535 | set to NULL |
   | `annual_inc = 0` | 361 | set to NULL |
   | `emp_length` missing | 78,511 (5.8%) | kept as `'Unknown'` (default rate 26.9% vs 19.5% for known) |

4. **Analysis** in SQL: `GROUP BY`/`HAVING`, `CASE WHEN`, CTEs, window functions (`RANK`, `LAG`).
5. **Dashboard** in Power BI with DAX measures (default rate, net return).

## Key findings

1. **Credit grade is the strongest risk signal.** Default rate rises from **6.0% (A)** to **49.9% (G)**, about 8x.
2. **Longer terms look twice as risky, but mostly because of mix.** Overall, 60-month loans default at 32.5% vs 16.0% for 36-month. Within the same grade (2012-2013 cohort) the gap is only about **1.3-1.5x**, because 60-month loans are concentrated in low grades (67% of grade E, 97% of grade G, but 2.7% of grade A).
3. **High DTI amplifies risk in every grade.** DTI >= 30 defaults at 29.2% vs 14.9% for DTI < 10. For grade F, default rises from 36.8% to 54.1%.
4. **Lower income and certain purposes show higher default rates:** income < $30k 24.4% vs > $100k 15.9%; `small_business` 29.7% vs `credit_card` 16.9% and `car` 14.7% (groups over 10,000 loans). These are single-factor comparisons, not controlled for grade.
5. **Interest rates covered the risk on fully matured loans.** On the 2012-2013 cohort, net return (total paid minus amount lent, divided by amount lent) is positive for every grade, from **+8.1% (A)** to **+19.3% (G)**. Annualised roughly (net return divided by term), the spread is much smaller, about 2.6% to 4.5% per year, while the default rate differs by about 5x.

## Limitations

- **Right-censoring.** The data keeps only finished loans and stops in 2018. For loans issued from about 2015 onward, still-performing loans are missing, which makes returns look worse than they are. Over the full dataset, grades E-G appear to lose money (-1.4% to -8.8%); this is a data artefact and disappears on the fully matured 2012-2013 cohort. For the same reason, yearly default trends for 2015+ are not reliable.
- **Correlation, not causation.** Most breakdowns are single-factor and not controlled for grade (for example income, purpose, state, `emp_length`).
- **Net return** is lifetime, nominal, and excludes cost of funds and operating costs.
- **Cohort 2012-2013** came during an economic recovery, so results may not hold in a downturn.
- Very small cells (grade G with 36 months: 39 loans; grade A with 60 months: 770 loans) are not used for conclusions.

## Suggested next steps

- Control for grade, term and DTI together (for example a logistic regression in Python) to isolate each factor.
- Repeat the return analysis on other matured cohorts (2010-2011) to test robustness.
- Review pricing for grades E-G rather than stopping lending, since the interest rate seems to compensate for risk in this cohort.

## Repository structure

```
lending-club-credit-risk/
├── README.md
├── findings.md
├── python/clean_data.py
├── sql/            # 00_create_view_loans_clean.sql, q02... q14
├── dashboard/      # screenshots (and .pbix if under 100 MB)
```

The raw dataset is not included because of its size; download it from the Kaggle link above.

